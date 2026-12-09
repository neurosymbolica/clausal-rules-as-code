% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [decide_pipl_state_organs/2, pipl_state_organs_checklist/2, state_organ_rules_apply/3, statutory_bounds/3, notice_duty/3, storage_and_provision_abroad/3]).
:- use_module(m__cn_pipl_state_organs_fixtures, [pipl_state_organs_subject/1, pipl_state_organs_profile_for/2]).

query_name(state_organ_rules_apply).
query_name(statutory_bounds).
query_name(notice_duty).
query_name(storage_and_provision_abroad).

query_vocabulary(state_organ_rules_apply, [cn_pipl_art_33_p1, cn_pipl_art_37_p1]).
query_vocabulary(statutory_bounds, [cn_pipl_art_33_p1, cn_pipl_art_34_p1, cn_pipl_art_37_p1]).
query_vocabulary(notice_duty, [cn_pipl_art_33_p1, cn_pipl_art_35_p1, cn_pipl_art_37_p1]).
query_vocabulary(storage_and_provision_abroad, [cn_pipl_art_33_p1, cn_pipl_art_36_p1, cn_pipl_art_37_p1]).

subject_query(Subject - Query) :-
    pipl_state_organs_subject(Subject),
    query_name(Query).

answers_exactly_once(Subject - Query) :-
    pipl_state_organs_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, 1).

facade_answers_exactly_once(Subject) :-
    pipl_state_organs_profile_for(Subject, Profile),
    findall(Verdict, decide_pipl_state_organs(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

citation_shape(pinned_text_not_applicable, []).
citation_shape(Result, [_|_]) :-
    atom(Result),
    dif(Result, pinned_text_not_applicable).
citation_shape(indeterminate([_]), []).
citation_shape(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)]), []).
citation_shape(input_problems([_|_]), []).

citation_in_vocabulary(Keys, cite(Key)) :-
    memberchk_free(Key, Keys).

memberchk_free(Key, Keys) :-
    member(Key, Keys).

well_cited(Subject - Query) :-
    pipl_state_organs_profile_for(Subject, Profile),
    call(Query, Profile, Result, Citations),
    citation_shape(Result, Citations),
    query_vocabulary(Query, Keys),
    maplist(citation_in_vocabulary(Keys), Citations),
    sort(Citations, CitationSet),
    length(CitationSet, Count),
    length(Citations, Count).

test(totality_every_subject_classifies) :-
    findall(Subject, pipl_state_organs_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(facade_answers_exactly_once, Subjects).
test(determinism_every_query_answers_once_per_subject) :-
    findall(Pair, subject_query(Pair), Pairs),
    Pairs = [_|_],
    maplist(answers_exactly_once, Pairs).
test(citations_are_well_formed_for_every_answer) :-
    findall(Pair, subject_query(Pair), Pairs),
    maplist(well_cited, Pairs).
test(text_not_in_force_settles_every_query) :-
    findall(Result, (query_name(Query), pipl_state_organs_profile_for(state_organ_text_not_in_force, Profile), call(Query, Profile, Result, _)), Results),
    Results == [pinned_text_not_applicable, pinned_text_not_applicable, pinned_text_not_applicable, pinned_text_not_applicable].
test(empty_profile_names_the_text_key_in_every_query) :-
    findall(Result, (query_name(Query), call(Query, [], Result, _)), Results),
    Results == [indeterminate([pinned_text_in_force_on_reference_day]), indeterminate([pinned_text_in_force_on_reference_day]), indeterminate([pinned_text_in_force_on_reference_day]), indeterminate([pinned_text_in_force_on_reference_day])].
test(an_unread_key_changes_no_answer) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    state_organ_rules_apply(Profile, Before, BeforeCitations),
    append(Profile, [attribute(security_assessment_conducted, true)], Extended),
    state_organ_rules_apply(Extended, After, AfterCitations),
    Before == After,
    BeforeCitations == AfterCitations.
test(checklist_has_one_row_per_article_for_every_subject) :-
    findall(Length, (pipl_state_organs_subject(Subject), pipl_state_organs_profile_for(Subject, Profile), pipl_state_organs_checklist(Profile, Items), length(Items, Length)), Lengths),
    sort(Lengths, LengthSet),
    LengthSet == [4].

test(citation_shape_rejects_cited_pinned_text_not_applicable, fail) :-
    citation_shape(pinned_text_not_applicable, [cite(cn_pipl_art_33_p1)]).
test(citation_shape_rejects_cited_indeterminate, fail) :-
    citation_shape(indeterminate([handler_category]), [cite(cn_pipl_art_33_p1)]).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_once_per_subject, citations_are_well_formed_for_every_answer, text_not_in_force_settles_every_query, empty_profile_names_the_text_key_in_every_query, an_unread_key_changes_no_answer, checklist_has_one_row_per_article_for_every_subject]).
cp_test_fail_names([citation_shape_rejects_cited_pinned_text_not_applicable, citation_shape_rejects_cited_indeterminate]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
