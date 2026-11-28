% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_kernel, [eprivacy_scope_confidentiality_restrictions_input_problems/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_citations, [citation/2, implements/1]).

test(the_services_results_are_distinct) :-
    dif(in_scope, out_of_scope).
test(the_confidentiality_results_are_distinct) :-
    dif(prohibited, not_prohibited),
    dif(prohibited, not_applicable),
    dif(not_prohibited, not_applicable).
test(the_restriction_results_are_distinct) :-
    dif(restriction_within_article_15_1, restriction_outside_article_15_1).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = eprivacy_scope_confidentiality_restrictions_verdict(not_prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]),
    Verdict = eprivacy_scope_confidentiality_restrictions_verdict(Status, Citations),
    Status == not_prohibited,
    Citations == [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)].
test(the_indeterminate_status_names_one_key) :-
    Status = indeterminate([scope_processing_of_personal_data]),
    Status = indeterminate([Key]),
    Key == scope_processing_of_personal_data.
test(the_referral_status_destructures) :-
    Status = needs_legal_review(open_textured(restriction_necessary_appropriate_proportionate_in_democratic_society, cite(eu_dir_2002_58_art_15_1)), [inputs_relied_on([restriction_by_legislative_measure - true, restriction_necessary_appropriate_proportionate_in_democratic_society - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]),
    Key == restriction_necessary_appropriate_proportionate_in_democratic_society,
    Citation == eu_dir_2002_58_art_15_1,
    Pairs == [restriction_by_legislative_measure - true, restriction_necessary_appropriate_proportionate_in_democratic_society - unsure].
test(the_input_problems_status_destructures) :-
    Status = input_problems([wrong_type(profile)]),
    Status = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(the_services_citation_is_recorded) :-
    citation(eu_dir_2002_58_art_3, _Record).
test(the_confidentiality_citations_are_recorded) :-
    citation(eu_dir_2002_58_art_5_1, _FirstRecord),
    citation(eu_dir_2002_58_art_5_2, _SecondRecord),
    citation(eu_dir_2002_58_art_15_1, _ThirdRecord).
test(the_citation_record_has_label_reference_and_verbatim) :-
    citation(eu_dir_2002_58_art_3, [label - _Label, ref - _Reference, verbatim - _Verbatim]).
test(the_definition_keys_implement) :-
    implements(eu_dir_2002_58_art_2_a),
    implements(eu_dir_2002_58_art_2_b),
    implements(eu_dir_2002_58_art_2_d),
    implements(eu_dir_2002_58_art_2_f).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, eprivacy_scope_confidentiality_restrictions_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, eprivacy_scope_confidentiality_restrictions_input_problems([attribute(scope_processing_of_personal_data, unsure), attribute(scope_network_in_the_community, true), attribute(confidentiality_act_kind, recording), attribute(restriction_objective, defence)], Problems), Answers),
    Answers == [[]].
test(unsure_is_outside_a_boolean) :-
    findall(Problems, eprivacy_scope_confidentiality_restrictions_input_problems([attribute(scope_network_in_the_community, unsure)], Problems), Answers),
    Answers == [[wrong_type(scope_network_in_the_community)]].
test(a_duplicate_key_is_never_also_wrong_type) :-
    findall(Problems, eprivacy_scope_confidentiality_restrictions_input_problems([attribute(restricted_provision, article_5), attribute(restricted_provision, nonsense)], Problems), Answers),
    Answers == [[duplicate_key(restricted_provision)]].
test(contract_problems_come_before_unknown_keys) :-
    findall(Problems, eprivacy_scope_confidentiality_restrictions_input_problems([attribute(extra_key, true), attribute(confidentiality_act_kind, singing)], Problems), Answers),
    Answers == [[wrong_type(confidentiality_act_kind), unknown_key(extra_key)]].
test(an_unbound_key_is_named_as_given) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, eprivacy_scope_confidentiality_restrictions_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, eprivacy_scope_confidentiality_restrictions_input_problems(_Profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_value_is_wrong_type) :-
    findall(Problems, eprivacy_scope_confidentiality_restrictions_input_problems([attribute(recording_legally_authorised, _Value)], Problems), Answers),
    Answers == [[wrong_type(recording_legally_authorised)]].

test(an_invented_citation_key_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(a_well_formed_profile_is_not_wrong_type_profile, fail) :-
    eprivacy_scope_confidentiality_restrictions_input_problems([attribute(scope_network_in_the_community, true)], [wrong_type(profile)]).

cp_test_names([the_services_results_are_distinct, the_confidentiality_results_are_distinct, the_restriction_results_are_distinct, the_verdict_term_carries_status_and_citations, the_indeterminate_status_names_one_key, the_referral_status_destructures, the_input_problems_status_destructures, the_services_citation_is_recorded, the_confidentiality_citations_are_recorded, the_citation_record_has_label_reference_and_verbatim, the_definition_keys_implement, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, unsure_is_outside_a_boolean, a_duplicate_key_is_never_also_wrong_type, contract_problems_come_before_unknown_keys, an_unbound_key_is_named_as_given, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, an_unbound_value_is_wrong_type]).
cp_test_fail_names([an_invented_citation_key_is_not_recorded, a_well_formed_profile_is_not_wrong_type_profile]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
