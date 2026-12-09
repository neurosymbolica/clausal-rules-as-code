% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_kernel, [pipl_state_organs_input_problems/2]).
:- use_module(m__cn_pipl_state_organs_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, pipl_state_organs_input_problems([], Problems), Solutions),
    Solutions == [[]].
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, pipl_state_organs_input_problems([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(within_necessary_scope_and_limit, unsure)], Problems), Solutions),
    Solutions == [[]].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, pipl_state_organs_input_problems(nothing, Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, pipl_state_organs_input_problems(_Unbound, Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    pipl_state_organs_input_problems([attribute(article_18_1_case, unsure)], Problems),
    Problems == [wrong_type(article_18_1_case)].
test(a_repeated_key_is_duplicate_key_only) :-
    pipl_state_organs_input_problems([attribute(provision_abroad_intended, true), attribute(provision_abroad_intended, maybe)], Problems),
    Problems == [duplicate_key(provision_abroad_intended)].
test(contract_problems_come_before_unknown_keys) :-
    pipl_state_organs_input_problems([attribute(colour, red), attribute(handler_category, unsure), attribute(colour, blue)], Problems),
    Problems == [wrong_type(handler_category), unknown_key(colour)].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = pipl_state_organs_verdict(applies_to_state_organ, [cite(cn_pipl_art_33_p1)]),
    Verdict = pipl_state_organs_verdict(Status, Citations),
    Status == applies_to_state_organ,
    Citations == [cite(cn_pipl_art_33_p1)].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([pinned_text_in_force_on_reference_day]),
    Result = indeterminate([MissingKey]),
    MissingKey == pinned_text_in_force_on_reference_day.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(within_necessary_scope_and_limit, cite(cn_pipl_art_34_p1)), [inputs_relied_on([within_necessary_scope_and_limit - unsure])]),
    Result = needs_legal_review(open_textured(Input, cite(ArticleKey)), [inputs_relied_on(Pairs)]),
    Input == within_necessary_scope_and_limit,
    ArticleKey == cn_pipl_art_34_p1,
    Pairs == [within_necessary_scope_and_limit - unsure].
test(the_coverage_atoms_are_distinct) :-
    dif(applies_to_state_organ, applies_to_authorised_organisation),
    dif(applies_to_state_organ, section_not_applicable),
    dif(section_not_applicable, pinned_text_not_applicable).
test(the_article_atoms_are_distinct) :-
    dif(within_article_34, outside_article_34),
    dif(notice_owed, notice_not_owed),
    dif(store_within_china, provision_abroad_not_permitted),
    dif(security_assessment_required, provision_abroad_after_security_assessment).
test(the_article_33_citation_is_recorded) :-
    citation(cn_pipl_art_33_p1, _Record).
test(every_load_bearing_citation_is_recorded) :-
    citation(cn_pipl_art_34_p1, _RecordThirtyFour),
    citation(cn_pipl_art_35_p1, _RecordThirtyFive),
    citation(cn_pipl_art_36_p1, _RecordThirtySix),
    citation(cn_pipl_art_37_p1, _RecordThirtySeven).
test(the_marker_holds_for_a_recorded_key) :-
    implements(cn_pipl_art_37_p1).

test(a_crisp_key_given_true_is_not_wrong_type, fail) :-
    pipl_state_organs_input_problems([attribute(article_18_1_case, true)], [wrong_type(article_18_1_case)]).
test(the_marker_fails_for_the_placeholder_key, fail) :-
    implements(cn_todo_primary_source).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_crisp_key_given_unsure_is_wrong_type, a_repeated_key_is_duplicate_key_only, contract_problems_come_before_unknown_keys, the_verdict_term_carries_status_and_citations, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_coverage_atoms_are_distinct, the_article_atoms_are_distinct, the_article_33_citation_is_recorded, every_load_bearing_citation_is_recorded, the_marker_holds_for_a_recorded_key]).
cp_test_fail_names([a_crisp_key_given_true_is_not_wrong_type, the_marker_fails_for_the_placeholder_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
