% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_projects_and_development_kernel, [dora_rts_projects_and_development_input_problems/2]).
:- use_module(m__eu_dora_rts_projects_and_development_citations, [citation/2, implements/1]).

test(the_required_term_carries_its_duties) :-
    Result = required([ict_project_management_policy, elements_for_effective_project_management]),
    Result = required(Duties),
    Duties == [ict_project_management_policy, elements_for_effective_project_management].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([user_developed_systems_covered]),
    Result = outstanding(Duties),
    Duties == [user_developed_systems_covered].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([Key]),
    Key == financial_entity_is_article_16_1_entity.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(project_policy_contains_relevant_milestones, cite(eu_reg_2024_1774_art_15_3_e)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, project_policy_contains_relevant_milestones - unsure])]),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == project_policy_contains_relevant_milestones,
    Citation == cite(eu_reg_2024_1774_art_15_3_e),
    Pairs == [financial_entity_is_article_16_1_entity - false, project_policy_contains_relevant_milestones - unsure].
test(the_facade_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_projects_and_development_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    Verdict = dora_rts_projects_and_development_verdict(Status, Citations),
    Status == simplified_framework_entity,
    Citations == [cite(eu_reg_2022_2554_art_16_1)].
test(the_complete_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, simplified_framework_entity),
    dif(incomplete, simplified_framework_entity).
test(the_outstanding_atoms_are_distinct) :-
    dif(none_outstanding, simplified_framework_entity),
    dif(none_outstanding, complete).
test(the_conditioned_entity_types_are_distinct) :-
    dif(central_counterparty, central_securities_depository).
test(the_first_duty_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_15_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _).
test(the_last_paragraph_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_16_9, _).
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2024_1774_art_16_5_a).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_rts_projects_and_development_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_projects_and_development_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(project_policy_contains_relevant_milestones, unsure)], []).
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    findall(Problems, dora_rts_projects_and_development_input_problems(not_a_list, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_not_a_profile) :-
    dora_rts_projects_and_development_input_problems(_, [wrong_type(profile)]).
test(an_unsure_gate_is_wrong_type) :-
    dora_rts_projects_and_development_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(an_unknown_entity_type_is_wrong_type) :-
    dora_rts_projects_and_development_input_problems([attribute(dora_entity_type, bank)], [wrong_type(dora_entity_type)]).
test(a_repeated_key_is_a_duplicate_only) :-
    findall(Problems, dora_rts_projects_and_development_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, unsure)], Problems), Answers),
    Answers == [[duplicate_key(financial_entity_is_article_16_1_entity)]].
test(a_key_outside_the_contract_is_unknown) :-
    dora_rts_projects_and_development_input_problems([attribute(turnover, 7)], [unknown_key(turnover)]).
test(contract_problems_come_before_unknown_keys) :-
    dora_rts_projects_and_development_input_problems([attribute(turnover, 7), attribute(dora_entity_type, bank)], [wrong_type(dora_entity_type), unknown_key(turnover)]).

test(the_provenance_marker_fails_for_a_shortened_key, fail) :-
    implements(art_16_5_a).
test(a_well_formed_profile_has_no_wrong_type, fail) :-
    dora_rts_projects_and_development_input_problems([attribute(financial_entity_is_article_16_1_entity, false)], [wrong_type(_)]).

cp_test_names([the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_facade_verdict_term_carries_status_and_citations, the_complete_atoms_are_distinct, the_outstanding_atoms_are_distinct, the_conditioned_entity_types_are_distinct, the_first_duty_citation_is_recorded, the_gate_citation_is_recorded, the_last_paragraph_citation_is_recorded, the_provenance_marker_holds_for_a_recorded_key, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, an_unsure_gate_is_wrong_type, an_unknown_entity_type_is_wrong_type, a_repeated_key_is_a_duplicate_only, a_key_outside_the_contract_is_unknown, contract_problems_come_before_unknown_keys]).
cp_test_fail_names([the_provenance_marker_fails_for_a_shortened_key, a_well_formed_profile_has_no_wrong_type]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
