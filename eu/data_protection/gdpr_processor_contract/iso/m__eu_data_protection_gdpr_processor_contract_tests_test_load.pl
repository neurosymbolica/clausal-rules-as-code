% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_processor_contract_kernel, [gdpr_processor_contract_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_missing_and_citations) :-
    Verdict = processor_contract_verdict(ineligible, [contract_in_writing], [cite(eu_reg_2016_679_art_28_9)]),
    Verdict = processor_contract_verdict(Status, Missing, Citations),
    Status == ineligible,
    Missing == [contract_in_writing],
    Citations == [cite(eu_reg_2016_679_art_28_9)].
test(the_not_applicable_verdict_cites_the_processor_definition) :-
    Verdict = processor_contract_verdict(not_applicable, [], [cite(eu_reg_2016_679_art_4_8)]),
    Verdict = processor_contract_verdict(Status, Missing, [cite(CitationKey)]),
    Status == not_applicable,
    Missing == [],
    citation(CitationKey, _Record).
test(the_referral_status_destructures) :-
    Status = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_29), cite(eu_reg_2016_679_art_29)), [resolution(cite(eu_reg_2016_679_art_29), not_attempted), inputs_relied_on([processing_on_behalf_of_controller - true])]),
    Status = needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, Resolution), inputs_relied_on(Pairs)]),
    Citation == cite(eu_reg_2016_679_art_29),
    Resolution == not_attempted,
    Pairs == [processing_on_behalf_of_controller - true].
test(the_checklist_item_destructures) :-
    Item = checklist_item(stipulates_security_measures, cite(eu_reg_2016_679_art_28_3_c), met),
    Item = checklist_item(Key, cite(CitationKey), State),
    Key == stipulates_security_measures,
    State == met,
    citation(CitationKey, _Record).
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible),
    dif(eligible, not_applicable),
    dif(ineligible, not_applicable).
test(the_checklist_states_are_distinct) :-
    dif(met, unmet),
    dif(met, open_by_absence),
    dif(met, open_by_judgement),
    dif(unmet, open_by_absence),
    dif(unmet, open_by_judgement),
    dif(open_by_absence, open_by_judgement).
test(the_indeterminate_status_is_a_compound_not_the_bare_atom) :-
    Status = indeterminate([processing_on_behalf_of_controller]),
    dif(Status, indeterminate).
test(the_point_a_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_28_3_a, _Record).
test(the_article_29_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_29, _Record).
test(implements_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_28_10).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_processor_contract_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(processing_on_behalf_of_controller, true), attribute(processor_determines_purposes_and_means, false), attribute(contract_in_writing, true), attribute(subprocessor_authorisation, general_written), attribute(standard_clauses_adopted, attested(true, attestation(by, at, reason, none)))],
    findall(Problems, gdpr_processor_contract_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_an_attribute_list_is_a_profile_problem) :-
    findall(Problems, gdpr_processor_contract_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unsure_crisp_key_is_a_wrong_type) :-
    findall(Problems, gdpr_processor_contract_input_problems([attribute(contract_in_writing, unsure)], Problems), Answers),
    Answers == [[wrong_type(contract_in_writing)]].
test(an_unsure_judgement_is_not_a_problem) :-
    findall(Problems, gdpr_processor_contract_input_problems([attribute(contract_binding_on_processor, unsure)], Problems), Answers),
    Answers == [[]].
test(a_repeated_key_is_a_duplicate_key) :-
    Profile = [attribute(contract_in_writing, true), attribute(contract_in_writing, true)],
    findall(Problems, gdpr_processor_contract_input_problems(Profile, Problems), Answers),
    Answers == [[duplicate_key(contract_in_writing)]].
test(a_key_outside_the_contract_is_an_unknown_key) :-
    findall(Problems, gdpr_processor_contract_input_problems([attribute(controller_mood, unsure)], Problems), Answers),
    Answers == [[unknown_key(controller_mood)]].
test(a_bare_outside_fact_value_is_a_wrong_type) :-
    findall(Problems, gdpr_processor_contract_input_problems([attribute(processing_required_by_union_or_member_state_law, true)], Problems), Answers),
    Answers == [[wrong_type(processing_required_by_union_or_member_state_law)]].

test(implements_fails_for_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).
test(a_well_formed_profile_is_not_a_profile_problem, fail) :-
    gdpr_processor_contract_input_problems([attribute(contract_in_writing, true)], [wrong_type(profile)]).

cp_test_names([the_verdict_term_carries_status_missing_and_citations, the_not_applicable_verdict_cites_the_processor_definition, the_referral_status_destructures, the_checklist_item_destructures, the_verdict_atoms_are_distinct, the_checklist_states_are_distinct, the_indeterminate_status_is_a_compound_not_the_bare_atom, the_point_a_citation_is_recorded, the_article_29_citation_is_recorded, implements_succeeds_for_a_recorded_key, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_a_profile_problem, an_unsure_crisp_key_is_a_wrong_type, an_unsure_judgement_is_not_a_problem, a_repeated_key_is_a_duplicate_key, a_key_outside_the_contract_is_an_unknown_key, a_bare_outside_fact_value_is_a_wrong_type]).
cp_test_fail_names([implements_fails_for_an_unrecorded_key, a_well_formed_profile_is_not_a_profile_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
