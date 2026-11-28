% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_policies_and_risk_management_kernel, [dora_rts_policies_and_risk_management_input_problems/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_policies_and_risk_management_verdict(complete, [cite(eu_reg_2024_1774_art_1), cite(eu_reg_2024_1774_art_2_1), cite(eu_reg_2024_1774_art_2_2), cite(eu_reg_2024_1774_art_3)]),
    Verdict = dora_rts_policies_and_risk_management_verdict(Status, Citations),
    Status == complete,
    length(Citations, 4).
test(the_gate_verdict_term_carries_its_citation) :-
    Verdict = dora_rts_policies_and_risk_management_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    Verdict = dora_rts_policies_and_risk_management_verdict(Status, [cite(CitationKey)]),
    Status == simplified_framework_entity,
    CitationKey == eu_reg_2022_2554_art_16_1.
test(the_status_compounds_destructure) :-
    Missing = indeterminate([financial_entity_is_article_16_1_entity]),
    Missing = indeterminate([MissingKey]),
    MissingKey == financial_entity_is_article_16_1_entity,
    Review = needs_legal_review(open_textured(size_risk_profile_and_complexity_taken_into_account, cite(eu_reg_2024_1774_art_1)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, size_risk_profile_and_complexity_taken_into_account - unsure])]),
    Review = needs_legal_review(open_textured(ReviewKey, cite(ReviewCitation)), [inputs_relied_on(Pairs)]),
    ReviewKey == size_risk_profile_and_complexity_taken_into_account,
    ReviewCitation == eu_reg_2024_1774_art_1,
    length(Pairs, 2).
test(the_list_results_destructure) :-
    Required = required([risk_profile_and_complexity_consideration, embedding_of_security_policies]),
    Required = required([FirstDuty|_]),
    FirstDuty == risk_profile_and_complexity_consideration,
    Outstanding = outstanding([assessment_of_corrective_actions]),
    Outstanding = outstanding([OnlyDuty]),
    OnlyDuty == assessment_of_corrective_actions.
test(the_verdict_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, simplified_framework_entity),
    dif(incomplete, simplified_framework_entity),
    dif(none_outstanding, complete),
    dif(none_outstanding, simplified_framework_entity).
test(the_judgement_value_is_distinct_from_the_booleans) :-
    dif(unsure, true),
    dif(unsure, false).
test(the_article_1_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_1, _Record).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_second_run_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_3_c_run2, _Record).
test(the_citation_record_has_label_ref_verbatim) :-
    citation(eu_reg_2024_1774_art_3, [label - Label, ref - Reference, verbatim - Verbatim]),
    atom(Label),
    atom(Reference),
    atom(Verbatim).
test(a_recorded_key_implements) :-
    implements(eu_reg_2024_1774_art_2_2).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_rts_policies_and_risk_management_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_gate_has_no_problem) :-
    findall(Problems, dora_rts_policies_and_risk_management_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(size_risk_profile_and_complexity_taken_into_account, unsure)], Problems), Answers),
    Answers == [[]].
test(an_unsure_gate_is_wrong_type) :-
    findall(Problems, dora_rts_policies_and_risk_management_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], Problems), Answers),
    Answers == [[wrong_type(financial_entity_is_article_16_1_entity)]].
test(an_unknown_key_is_named) :-
    findall(Problems, dora_rts_policies_and_risk_management_input_problems([attribute(colour, red)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(a_repeated_key_is_duplicate) :-
    findall(Problems, dora_rts_policies_and_risk_management_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, true)], Problems), Answers),
    Answers == [[duplicate_key(financial_entity_is_article_16_1_entity)]].
test(a_non_list_profile_is_wrong_type) :-
    findall(Problems, dora_rts_policies_and_risk_management_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].

test(the_placeholder_key_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(the_placeholder_key_does_not_implement, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([the_verdict_term_carries_status_and_citations, the_gate_verdict_term_carries_its_citation, the_status_compounds_destructure, the_list_results_destructure, the_verdict_atoms_are_distinct, the_judgement_value_is_distinct_from_the_booleans, the_article_1_citation_is_recorded, the_gate_citation_is_recorded, the_second_run_citation_is_recorded, the_citation_record_has_label_ref_verbatim, a_recorded_key_implements, an_empty_profile_has_no_problem, a_well_formed_gate_has_no_problem, an_unsure_gate_is_wrong_type, an_unknown_key_is_named, a_repeated_key_is_duplicate, a_non_list_profile_is_wrong_type]).
cp_test_fail_names([the_placeholder_key_is_not_recorded, the_placeholder_key_does_not_implement]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
