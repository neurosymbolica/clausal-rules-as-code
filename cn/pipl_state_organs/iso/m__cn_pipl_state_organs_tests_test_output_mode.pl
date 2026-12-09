% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [decide_pipl_state_organs/2, pipl_state_organs_status/2, pipl_state_organs_status_values/1, state_organ_rules_apply/3, statutory_bounds/3, notice_duty/3, storage_and_provision_abroad/3]).
:- use_module(m__cn_pipl_state_organs_fixtures, [pipl_state_organs_profile_for/2]).

all_answers(Subject, [Coverage, Bounds, Notice, Storage]) :-
    pipl_state_organs_profile_for(Subject, Profile),
    findall(Result - Citations, state_organ_rules_apply(Profile, Result, Citations), Coverage),
    findall(Result - Citations, statutory_bounds(Profile, Result, Citations), Bounds),
    findall(Result - Citations, notice_duty(Profile, Result, Citations), Notice),
    findall(Result - Citations, storage_and_provision_abroad(Profile, Result, Citations), Storage).

test(base_state_organ_answers) :-
    all_answers(state_organ_full_compliance, Answers),
    Answers == [[applies_to_state_organ - [cite(cn_pipl_art_33_p1)]], [within_article_34 - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]], [notice_owed - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]], [store_within_china - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]]].
test(authorised_organisation_answers) :-
    all_answers(authorised_organisation_for_statutory_duties, Answers),
    Answers == [[applies_to_authorised_organisation - [cite(cn_pipl_art_37_p1)]], [within_article_34 - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]], [notice_owed - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]], [provision_abroad_after_security_assessment - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]]].
test(authorised_organisation_not_for_duties_answers) :-
    all_answers(authorised_organisation_not_for_statutory_duties, Answers),
    Answers == [[section_not_applicable - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_37_p1)]], [section_not_applicable - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]], [section_not_applicable - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]], [section_not_applicable - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]]].
test(state_organ_not_for_duties_answers) :-
    all_answers(state_organ_not_for_statutory_duties, Answers),
    Answers == [[applies_to_state_organ - [cite(cn_pipl_art_33_p1)]], [section_not_applicable - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]], [section_not_applicable - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]], [store_within_china - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]]].
test(text_not_in_force_answers) :-
    all_answers(state_organ_text_not_in_force, Answers),
    Answers == [[pinned_text_not_applicable - []], [pinned_text_not_applicable - []], [pinned_text_not_applicable - []], [pinned_text_not_applicable - []]].
test(empty_profile_answers) :-
    all_answers(empty_profile, Answers),
    Answers == [[indeterminate([pinned_text_in_force_on_reference_day]) - []], [indeterminate([pinned_text_in_force_on_reference_day]) - []], [indeterminate([pinned_text_in_force_on_reference_day]) - []], [indeterminate([pinned_text_in_force_on_reference_day]) - []]].
test(handler_unstated_answers) :-
    all_answers(handler_category_unstated, Answers),
    Answers == [[indeterminate([handler_category]) - []], [indeterminate([handler_category]) - []], [indeterminate([handler_category]) - []], [indeterminate([handler_category]) - []]].
test(authorised_purpose_unstated_answers) :-
    all_answers(authorised_organisation_purpose_unstated, Answers),
    Answers == [[indeterminate([processing_for_statutory_duties]) - []], [indeterminate([processing_for_statutory_duties]) - []], [indeterminate([processing_for_statutory_duties]) - []], [indeterminate([processing_for_statutory_duties]) - []]].
test(referral_answers_carry_no_citations) :-
    all_answers(state_organ_true_necessity_unsure, [_, _, _, Storage]),
    Storage == [needs_legal_review(open_textured(provision_abroad_truly_necessary, cite(cn_pipl_art_36_p1)), [inputs_relied_on([provision_abroad_truly_necessary - unsure])]) - []].
test(input_problem_answers) :-
    all_answers(profile_with_unknown_key, Answers),
    Answers == [[input_problems([unknown_key(favourite_colour)]) - []], [input_problems([unknown_key(favourite_colour)]) - []], [input_problems([unknown_key(favourite_colour)]) - []], [input_problems([unknown_key(favourite_colour)]) - []]].
test(the_baseline_profile_yields_exactly_one_status) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    findall(Status, pipl_state_organs_status(Profile, Status), Statuses),
    Statuses == [applies_to_state_organ].
test(status_holds_with_the_verdict_bound) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    pipl_state_organs_status(Profile, applies_to_state_organ).
test(the_verdict_carries_a_citation) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    findall(Verdict, decide_pipl_state_organs(Profile, Verdict), Verdicts),
    Verdicts == [pipl_state_organs_verdict(applies_to_state_organ, [cite(cn_pipl_art_33_p1)])].

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    pipl_state_organs_status_values(StatusValues),
    member(OtherStatus, StatusValues),
    dif(OtherStatus, applies_to_state_organ),
    pipl_state_organs_status(Profile, OtherStatus).
test(every_other_bound_status_is_rejected, fail) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    pipl_state_organs_status_values(StatusValues),
    member(OtherStatus, StatusValues),
    dif(OtherStatus, applies_to_state_organ),
    decide_pipl_state_organs(Profile, pipl_state_organs_verdict(OtherStatus, _)).

cp_test_names([base_state_organ_answers, authorised_organisation_answers, authorised_organisation_not_for_duties_answers, state_organ_not_for_duties_answers, text_not_in_force_answers, empty_profile_answers, handler_unstated_answers, authorised_purpose_unstated_answers, referral_answers_carry_no_citations, input_problem_answers, the_baseline_profile_yields_exactly_one_status, status_holds_with_the_verdict_bound, the_verdict_carries_a_citation]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
