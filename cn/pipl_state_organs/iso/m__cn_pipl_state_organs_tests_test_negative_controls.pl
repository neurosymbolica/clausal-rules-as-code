% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [state_organ_rules_apply/3, statutory_bounds/3, notice_duty/3, storage_and_provision_abroad/3, pipl_state_organs_status_values/1]).
:- use_module(m__cn_pipl_state_organs_fixtures, [pipl_state_organs_profile_for/2]).

result_of(Query, Subject, Result) :-
    pipl_state_organs_profile_for(Subject, Profile),
    call(Query, Profile, Result, _Citations).

test(the_status_table_has_a_near_miss_atom) :-
    pipl_state_organs_status_values(StatusValues),
    StatusValues = [_, _|_].
test(state_organ_reached) :-
    result_of(state_organ_rules_apply, state_organ_full_compliance, applies_to_state_organ).
test(other_handler_not_reached) :-
    result_of(state_organ_rules_apply, other_handler_processing, section_not_applicable).
test(authorised_for_duties_reached) :-
    result_of(state_organ_rules_apply, authorised_organisation_for_statutory_duties, applies_to_authorised_organisation).
test(authorised_not_for_duties_not_reached) :-
    result_of(state_organ_rules_apply, authorised_organisation_not_for_statutory_duties, section_not_applicable).
test(text_not_in_force_not_applicable) :-
    result_of(state_organ_rules_apply, state_organ_text_not_in_force, pinned_text_not_applicable).
test(bounds_within) :-
    result_of(statutory_bounds, state_organ_full_compliance, within_article_34).
test(bounds_outside_authority) :-
    result_of(statutory_bounds, state_organ_outside_statutory_authority, outside_article_34).
test(bounds_beyond_necessity) :-
    result_of(statutory_bounds, state_organ_beyond_necessary_scope, outside_article_34).
test(bounds_necessity_unsure_referred) :-
    result_of(statutory_bounds, state_organ_necessity_unsure, needs_legal_review(open_textured(within_necessary_scope_and_limit, cite(cn_pipl_art_34_p1)), [inputs_relied_on([within_necessary_scope_and_limit - unsure])])).
test(bounds_not_for_duties_not_reached) :-
    result_of(statutory_bounds, state_organ_not_for_statutory_duties, section_not_applicable).
test(notice_owed_base) :-
    result_of(notice_duty, state_organ_full_compliance, notice_owed).
test(notice_article_18_case) :-
    result_of(notice_duty, state_organ_article_18_1_case, notice_not_owed).
test(notice_would_hinder) :-
    result_of(notice_duty, state_organ_notice_would_hinder, notice_not_owed).
test(notice_hindrance_unsure_referred) :-
    result_of(notice_duty, state_organ_hindrance_unsure, needs_legal_review(open_textured(notice_would_hinder_statutory_duties, cite(cn_pipl_art_35_p1)), [inputs_relied_on([notice_would_hinder_statutory_duties - unsure])])).
test(storage_within_china_base) :-
    result_of(storage_and_provision_abroad, state_organ_full_compliance, store_within_china).
test(storage_assessment_required) :-
    result_of(storage_and_provision_abroad, state_organ_security_assessment_required, security_assessment_required).
test(storage_after_assessment) :-
    result_of(storage_and_provision_abroad, authorised_organisation_for_statutory_duties, provision_abroad_after_security_assessment).
test(storage_not_truly_necessary) :-
    result_of(storage_and_provision_abroad, state_organ_provision_not_truly_necessary, provision_abroad_not_permitted).
test(storage_true_necessity_unsure_referred) :-
    result_of(storage_and_provision_abroad, state_organ_true_necessity_unsure, needs_legal_review(open_textured(provision_abroad_truly_necessary, cite(cn_pipl_art_36_p1)), [inputs_relied_on([provision_abroad_truly_necessary - unsure])])).
test(storage_assessment_unstated_named_first) :-
    result_of(storage_and_provision_abroad, state_organ_assessment_unstated, indeterminate([security_assessment_conducted])).
test(storage_state_organ_whatever_the_purpose) :-
    result_of(storage_and_provision_abroad, state_organ_not_for_statutory_duties, store_within_china).
test(storage_authorised_not_for_duties_not_reached) :-
    result_of(storage_and_provision_abroad, authorised_organisation_not_for_statutory_duties, section_not_applicable).
test(unknown_key_answered_first) :-
    result_of(state_organ_rules_apply, profile_with_unknown_key, input_problems([unknown_key(favourite_colour)])).
test(crisp_key_unsure_answered_first) :-
    result_of(notice_duty, crisp_key_given_unsure, input_problems([wrong_type(pinned_text_in_force_on_reference_day)])).

test(other_handler_is_not_a_state_organ, fail) :-
    result_of(state_organ_rules_apply, other_handler_processing, applies_to_state_organ).
test(authorised_not_for_duties_is_not_reached, fail) :-
    result_of(state_organ_rules_apply, authorised_organisation_not_for_statutory_duties, applies_to_authorised_organisation).
test(text_not_in_force_gives_no_state_organ_answer, fail) :-
    result_of(state_organ_rules_apply, state_organ_text_not_in_force, applies_to_state_organ).
test(bounds_outside_authority_is_not_within, fail) :-
    result_of(statutory_bounds, state_organ_outside_statutory_authority, within_article_34).
test(bounds_beyond_necessity_is_not_within, fail) :-
    result_of(statutory_bounds, state_organ_beyond_necessary_scope, within_article_34).
test(bounds_necessity_unsure_is_not_decided_crisply, fail) :-
    result_of(statutory_bounds, state_organ_necessity_unsure, within_article_34).
test(bounds_not_for_duties_is_not_within, fail) :-
    result_of(statutory_bounds, state_organ_not_for_statutory_duties, within_article_34).
test(notice_article_18_case_is_not_owed, fail) :-
    result_of(notice_duty, state_organ_article_18_1_case, notice_owed).
test(notice_would_hinder_is_not_owed, fail) :-
    result_of(notice_duty, state_organ_notice_would_hinder, notice_owed).
test(notice_hindrance_unsure_is_not_owed_crisply, fail) :-
    result_of(notice_duty, state_organ_hindrance_unsure, notice_owed).
test(storage_assessment_required_is_not_after_assessment, fail) :-
    result_of(storage_and_provision_abroad, state_organ_security_assessment_required, provision_abroad_after_security_assessment).
test(storage_after_assessment_is_not_required, fail) :-
    result_of(storage_and_provision_abroad, authorised_organisation_for_statutory_duties, security_assessment_required).
test(storage_not_truly_necessary_needs_no_assessment, fail) :-
    result_of(storage_and_provision_abroad, state_organ_provision_not_truly_necessary, security_assessment_required).
test(storage_assessment_unstated_is_not_referred, fail) :-
    result_of(storage_and_provision_abroad, state_organ_assessment_unstated, needs_legal_review(_, _)).
test(storage_state_organ_not_for_duties_is_reached, fail) :-
    result_of(storage_and_provision_abroad, state_organ_not_for_statutory_duties, section_not_applicable).
test(unknown_key_gets_no_coverage_answer, fail) :-
    result_of(state_organ_rules_apply, profile_with_unknown_key, applies_to_state_organ).

cp_test_names([the_status_table_has_a_near_miss_atom, state_organ_reached, other_handler_not_reached, authorised_for_duties_reached, authorised_not_for_duties_not_reached, text_not_in_force_not_applicable, bounds_within, bounds_outside_authority, bounds_beyond_necessity, bounds_necessity_unsure_referred, bounds_not_for_duties_not_reached, notice_owed_base, notice_article_18_case, notice_would_hinder, notice_hindrance_unsure_referred, storage_within_china_base, storage_assessment_required, storage_after_assessment, storage_not_truly_necessary, storage_true_necessity_unsure_referred, storage_assessment_unstated_named_first, storage_state_organ_whatever_the_purpose, storage_authorised_not_for_duties_not_reached, unknown_key_answered_first, crisp_key_unsure_answered_first]).
cp_test_fail_names([other_handler_is_not_a_state_organ, authorised_not_for_duties_is_not_reached, text_not_in_force_gives_no_state_organ_answer, bounds_outside_authority_is_not_within, bounds_beyond_necessity_is_not_within, bounds_necessity_unsure_is_not_decided_crisply, bounds_not_for_duties_is_not_within, notice_article_18_case_is_not_owed, notice_would_hinder_is_not_owed, notice_hindrance_unsure_is_not_owed_crisply, storage_assessment_required_is_not_after_assessment, storage_after_assessment_is_not_required, storage_not_truly_necessary_needs_no_assessment, storage_assessment_unstated_is_not_referred, storage_state_organ_not_for_duties_is_reached, unknown_key_gets_no_coverage_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
