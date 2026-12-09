% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_information_to_lead_overseer_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_kernel, [dora_ctpp_information_to_lead_overseer_input_problems/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_ctpp_information_to_lead_overseer_verdict(compliant, [cite(eu_reg_2025_295_art_4_3)]),
    Verdict = dora_ctpp_information_to_lead_overseer_verdict(Status, Citations),
    Status == compliant,
    Citations == [cite(eu_reg_2025_295_art_4_3)].
test(the_items_term_destructures_into_item_pairs) :-
    Result = items([item(remediation_plan, required)]),
    Result = items([item(ContentItem, Qualifier)]),
    ContentItem == remediation_plan,
    Qualifier == required.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(relevant_information_clearly_located, cite(eu_reg_2025_295_art_4_2_b)), [inputs_relied_on([relevant_information_clearly_located - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == relevant_information_clearly_located,
    CitationKey == eu_reg_2025_295_art_4_2_b,
    Pairs == [relevant_information_clearly_located - unsure].
test(the_indeterminate_term_holds_one_key) :-
    Result = indeterminate([provider_belongs_to_a_group]),
    Result = indeterminate([MissingKey]),
    MissingKey == provider_belongs_to_a_group.
test(the_compliance_atoms_are_distinct) :-
    dif(compliant, not_compliant),
    dif(compliant, no_submission_duty_in_this_regulation),
    dif(not_compliant, no_submission_duty_in_this_regulation).
test(the_qualifier_atoms_are_distinct) :-
    dif(required, required_where_applicable),
    dif(required, required_where_available),
    dif(required, required_on_request),
    dif(required_where_applicable, required_where_available),
    dif(required_where_applicable, required_on_request),
    dif(required_where_available, required_on_request),
    dif(required, not_named_for_this_document).
test(the_scope_atoms_are_distinct) :-
    dif(ict_services_of_the_group_as_a_whole, ict_services_of_the_provider).
test(the_clear_location_citation_is_recorded) :-
    citation(eu_reg_2025_295_art_4_2_b, _Record).
test(the_annex_citation_is_recorded) :-
    citation(eu_reg_2025_295_annex, _Record).
test(the_group_citation_is_recorded) :-
    citation(eu_reg_2025_295_art_1_2, _Record).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2025_295_art_3_1).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_ctpp_information_to_lead_overseer_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(provider_belongs_to_a_group, true), attribute(relevant_information_clearly_located, unsure)], []).
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    findall(Problems, dora_ctpp_information_to_lead_overseer_input_problems(profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_not_a_profile) :-
    dora_ctpp_information_to_lead_overseer_input_problems(_Profile, [wrong_type(profile)]).
test(unsure_is_wrong_type_for_a_fact_key) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(provided_according_to_annex_template, unsure)], [wrong_type(provided_according_to_annex_template)]).
test(a_repeated_contract_key_is_a_duplicate_only) :-
    findall(Problems, dora_ctpp_information_to_lead_overseer_input_problems([attribute(provider_belongs_to_a_group, true), attribute(provider_belongs_to_a_group, maybe)], Problems), Answers),
    Answers == [[duplicate_key(provider_belongs_to_a_group)]].
test(a_key_outside_the_contract_is_unknown_and_comes_last) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(colour, 7), attribute(in_language_customary_in_international_finance, english)], [wrong_type(in_language_customary_in_international_finance), unknown_key(colour)]).

test(the_minimum_items_term_is_not_the_items_term, fail) :-
    minimum_items([item(ict_security, required_on_request)]) = items(_).
test(an_atom_is_not_distinct_from_itself, fail) :-
    dif(compliant, compliant).
test(an_invented_key_is_not_implemented, fail) :-
    implements(eu_reg_2025_295_art_6_1).
test(an_invented_key_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(a_well_formed_profile_has_some_problem, fail) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(provider_belongs_to_a_group, true)], [_|_]).

cp_test_names([the_verdict_term_carries_status_and_citations, the_items_term_destructures_into_item_pairs, the_referral_term_destructures, the_indeterminate_term_holds_one_key, the_compliance_atoms_are_distinct, the_qualifier_atoms_are_distinct, the_scope_atoms_are_distinct, the_clear_location_citation_is_recorded, the_annex_citation_is_recorded, the_group_citation_is_recorded, a_recorded_key_is_implemented, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, unsure_is_wrong_type_for_a_fact_key, a_repeated_contract_key_is_a_duplicate_only, a_key_outside_the_contract_is_unknown_and_comes_last]).
cp_test_fail_names([the_minimum_items_term_is_not_the_items_term, an_atom_is_not_distinct_from_itself, an_invented_key_is_not_implemented, an_invented_key_is_not_recorded, a_well_formed_profile_has_some_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
