% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, decide_dora_rts_physical_hr_identity_and_access/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_subject/1, dora_rts_physical_hr_identity_and_access_profile_for/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).

subjects(Subjects) :-
    findall(Subject, dora_rts_physical_hr_identity_and_access_subject(Subject), Subjects).

subject_classifies(Subject) :-
    dora_rts_physical_hr_identity_and_access_subject(Subject),
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    decide_dora_rts_physical_hr_identity_and_access(Profile, _Verdict).

one_answer(Query, Subject) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), [_]).

status_compound(indeterminate([_])).
status_compound(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)|_])).
status_compound(input_problems([_|_])).

final_answer(complete).
final_answer(incomplete).
final_answer(none_outstanding).
final_answer(simplified_framework_entity).
final_answer(required([_|_])).
final_answer(outstanding([_|_])).

citation_rule(Result, []) :-
    status_compound(Result).
citation_rule(Result, [Citation|Citations]) :-
    final_answer(Result),
    maplist(known_citation, [Citation|Citations]).

citation_vocabulary([eu_reg_2024_1774_art_18_1, eu_reg_2024_1774_art_18_2, eu_reg_2024_1774_art_19, eu_reg_2024_1774_art_20_1, eu_reg_2024_1774_art_20_2, eu_reg_2024_1774_art_21, eu_reg_2024_1774_art_18_2_a, eu_reg_2024_1774_art_18_2_b, eu_reg_2024_1774_art_18_2_c, eu_reg_2024_1774_art_18_2_d, eu_reg_2024_1774_art_18_2_e_i, eu_reg_2024_1774_art_18_2_e_ii, eu_reg_2024_1774_art_19_a, eu_reg_2024_1774_art_19_b_i, eu_reg_2024_1774_art_19_b_ii, eu_reg_2024_1774_art_19_b_iii, eu_reg_2024_1774_art_20_2_a, eu_reg_2024_1774_art_20_2_b, eu_reg_2024_1774_art_21_a, eu_reg_2024_1774_art_21_b, eu_reg_2024_1774_art_21_c, eu_reg_2024_1774_art_21_d, eu_reg_2024_1774_art_21_e_i, eu_reg_2024_1774_art_21_e_ii, eu_reg_2024_1774_art_21_e_iii, eu_reg_2024_1774_art_21_e_iv, eu_reg_2024_1774_art_21_f_i, eu_reg_2024_1774_art_21_f_ii, eu_reg_2024_1774_art_21_g_i, eu_reg_2024_1774_art_21_g_ii, eu_reg_2024_1774_art_21_g_iii, eu_reg_2024_1774_art_21_g_iv, eu_reg_2022_2554_art_16_1]).

known_citation(cite(Key)) :-
    citation_vocabulary(Vocabulary),
    member(Key, Vocabulary).

answer_obeys_citation_rule(Query, Subject) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), [Result - Citations]),
    citation_rule(Result, Citations),
    sort(Citations, Unique),
    length(Citations, Count),
    length(Unique, Count).

one_problem_list(Profile) :-
    findall(Problems, dora_rts_physical_hr_identity_and_access_input_problems(Profile, Problems), [_]).

complete_subject(Subject) :-
    dora_rts_physical_hr_identity_and_access_subject(Subject),
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, complete, _).

none_outstanding_subject(Subject) :-
    dora_rts_physical_hr_identity_and_access_subject(Subject),
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, _).

listed_subject(Subject) :-
    dora_rts_physical_hr_identity_and_access_subject(Subject),
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding(_), _).

simplified_subject(Subject) :-
    dora_rts_physical_hr_identity_and_access_subject(Subject),
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, simplified_framework_entity, _).

has_none_outstanding(Subject) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, _).

is_complete(Subject) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, complete, _).

is_incomplete(Subject) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, incomplete, _).

simplified_everywhere(Subject) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_required(Profile, simplified_framework_entity, _),
    physical_hr_identity_and_access_duties_outstanding(Profile, simplified_framework_entity, _).

listed_in_duty_order(Subject) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding(Outstanding), _),
    physical_hr_identity_and_access_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], required(Duties), _),
    ordered_sublist(Outstanding, Duties).

ordered_sublist([], _).
ordered_sublist([Item|Items], [Item|Others]) :-
    ordered_sublist(Items, Others).
ordered_sublist([Item|Items], [Other|Others]) :-
    dif(Item, Other),
    ordered_sublist([Item|Items], Others).

test(totality_every_subject_classifies) :-
    subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(required_is_deterministic) :-
    subjects(Subjects),
    maplist(one_answer(physical_hr_identity_and_access_duties_required), Subjects).
test(complete_is_deterministic) :-
    subjects(Subjects),
    maplist(one_answer(physical_hr_identity_and_access_duties_complete), Subjects).
test(outstanding_is_deterministic) :-
    subjects(Subjects),
    maplist(one_answer(physical_hr_identity_and_access_duties_outstanding), Subjects).
test(required_obeys_the_citation_rule) :-
    subjects(Subjects),
    maplist(answer_obeys_citation_rule(physical_hr_identity_and_access_duties_required), Subjects).
test(complete_obeys_the_citation_rule) :-
    subjects(Subjects),
    maplist(answer_obeys_citation_rule(physical_hr_identity_and_access_duties_complete), Subjects).
test(outstanding_obeys_the_citation_rule) :-
    subjects(Subjects),
    maplist(answer_obeys_citation_rule(physical_hr_identity_and_access_duties_outstanding), Subjects).
test(the_input_check_has_one_answer_for_odd_terms) :-
    maplist(one_problem_list, [_Unbound, [attribute(colour, red)|_Tail], [_Element], [attribute(_FirstKey, true), attribute(_SecondKey, false)], [not_an_attribute], [attribute(7, true), attribute(7.0, true)], [attribute(f(x), true)], [attribute(financial_entity_is_article_16_1_entity, 1.0)], profile]).
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(complete_agrees_with_none_outstanding) :-
    findall(Subject, complete_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(has_none_outstanding, Subjects).
test(none_outstanding_agrees_with_complete) :-
    findall(Subject, none_outstanding_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(is_complete, Subjects).
test(an_outstanding_list_means_incomplete) :-
    findall(Subject, listed_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(is_incomplete, Subjects).
test(the_gate_true_answers_every_query_alike) :-
    findall(Subject, simplified_subject(Subject), Subjects),
    Subjects = [_, _|_],
    maplist(simplified_everywhere, Subjects).
test(outstanding_duties_follow_duty_order) :-
    findall(Subject, listed_subject(Subject), Subjects),
    maplist(listed_in_duty_order, Subjects).

cp_test_names([totality_every_subject_classifies, required_is_deterministic, complete_is_deterministic, outstanding_is_deterministic, required_obeys_the_citation_rule, complete_obeys_the_citation_rule, outstanding_obeys_the_citation_rule, the_input_check_has_one_answer_for_odd_terms, two_distinct_unbound_keys_are_two_keys, complete_agrees_with_none_outstanding, none_outstanding_agrees_with_complete, an_outstanding_list_means_incomplete, the_gate_true_answers_every_query_alike, outstanding_duties_follow_duty_order]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
