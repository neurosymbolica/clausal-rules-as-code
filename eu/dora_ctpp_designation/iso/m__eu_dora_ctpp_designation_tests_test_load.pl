% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_designation_kernel, [dora_ctpp_designation_input_problems/2]).
:- use_module(m__eu_dora_ctpp_designation_citations, [citation/2, citation_vocabulary/1, implements/1]).

vocabulary_key_recorded(Key) :-
    citation(Key, _).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_ctpp_designation_verdict(step_1_sub_criteria_fulfilled, [cite(eu_reg_2024_1502_art_1_1)]),
    Verdict = dora_ctpp_designation_verdict(Status, Citations),
    Status == step_1_sub_criteria_fulfilled,
    Citations == [cite(eu_reg_2024_1502_art_1_1)].
test(the_exclusion_result_carries_its_ground) :-
    Result = designation_not_applicable(single_member_state_provider),
    Result = designation_not_applicable(Ground),
    Ground == single_member_state_provider.
test(the_indicator_result_carries_its_items) :-
    Result = step_1_indicators([sub_criteria_1_1_and_1_2([credit_institution]), sub_criterion_2_1, sub_criterion_4_2([payment_institution])]),
    Result = step_1_indicators(Met),
    Met = [sub_criteria_1_1_and_1_2(Categories)|_],
    Categories == [credit_institution].
test(the_lead_overseer_results_carry_their_authorities) :-
    lead_overseer(eba) = lead_overseer(Authority),
    Authority == eba,
    lead_overseer_tied([eiopa, esma]) = lead_overseer_tied(Authorities),
    Authorities == [eiopa, esma].
test(the_duties_result_carries_its_duties) :-
    required([designate_coordination_point, notify_financial_entities_of_designation]) = required(Duties),
    Duties == [designate_coordination_point, notify_financial_entities_of_designation].
test(the_status_compounds_carry_their_lists) :-
    indeterminate([dora_entity_type]) = indeterminate(MissingKeys),
    MissingKeys == [dora_entity_type],
    input_problems([wrong_type(profile)]) = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(the_criteria_status_atoms_are_distinct) :-
    dif(step_1_sub_criteria_fulfilled, step_1_sub_criteria_not_fulfilled),
    dif(step_1_sub_criteria_fulfilled, not_an_ict_third_party_service_provider),
    dif(step_1_sub_criteria_not_fulfilled, not_an_ict_third_party_service_provider).
test(the_grounds_are_distinct) :-
    dif(financial_entity, article_127_2_tfeu_oversight_framework),
    dif(article_127_2_tfeu_oversight_framework, ict_intra_group_service_provider),
    dif(ict_intra_group_service_provider, single_member_state_provider),
    dif(financial_entity, single_member_state_provider).
test(the_authority_atoms_are_distinct) :-
    dif(eba, eiopa),
    dif(eiopa, esma),
    dif(eba, esma).
test(the_duty_atoms_are_distinct) :-
    dif(designate_coordination_point, notify_financial_entities_of_designation),
    dif(notify_financial_entities_of_designation, notify_lead_overseer_of_subsidiary_management_changes),
    dif(designate_coordination_point, notify_lead_overseer_of_subsidiary_management_changes).
test(a_designated_atom_is_not_the_undesignated_atom) :-
    dif(not_designated_as_critical, required([notify_financial_entities_of_designation])).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_ctpp_designation_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, dora_ctpp_designation_input_problems([attribute(dora_entity_type, ict_third_party_service_provider), attribute(g_sii_served_count, 1), attribute(o_sii_scores_of_o_siis_served, [3001]), attribute(systemic_impact_figures, [category_share_figures(credit_institution, 3, 20, 4000, 30000)]), attribute(substitutability_figures, [category_substitutability_figures(credit_institution, 1, 2, 20)])], Problems), Answers),
    Answers == [[]].
test(a_main_atom_beside_its_synonym_is_not_a_problem) :-
    dora_ctpp_designation_input_problems([attribute(substitutability_figures, [category_substitutability_figures(payment_institution, 1, 0, 20), category_substitutability_figures(exempted_payment_institution, 0, 1, 5)])], Problems),
    Problems == [].
test(a_term_that_is_not_a_list_is_no_profile) :-
    findall(Problems, dora_ctpp_designation_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_no_profile) :-
    dora_ctpp_designation_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_key_outside_the_contract_is_unknown) :-
    dora_ctpp_designation_input_problems([attribute(provider_turnover, 5)], Problems),
    Problems == [unknown_key(provider_turnover)].
test(an_unbound_key_is_reported_as_given) :-
    dora_ctpp_designation_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == Key.
test(a_float_count_is_outside_its_type) :-
    dora_ctpp_designation_input_problems([attribute(g_sii_served_count, 1.0)], Problems),
    Problems == [wrong_type(g_sii_served_count)].
test(the_exempted_credit_institution_is_no_entity_type) :-
    dora_ctpp_designation_input_problems([attribute(dora_entity_type, institution_exempted_pursuant_to_directive_2013_36)], Problems),
    Problems == [wrong_type(dora_entity_type)].
test(unsure_is_no_crisp_value) :-
    dora_ctpp_designation_input_problems([attribute(provider_designated_as_critical, unsure)], Problems),
    Problems == [wrong_type(provider_designated_as_critical)].
test(a_repeated_key_is_a_duplicate_only) :-
    dora_ctpp_designation_input_problems([attribute(dora_entity_type, ict_third_party_service_provider), attribute(dora_entity_type, not_a_type)], Problems),
    Problems == [duplicate_key(dora_entity_type)].
test(a_numerator_above_its_total_is_outside_the_record_type) :-
    dora_ctpp_designation_input_problems([attribute(systemic_impact_figures, [category_share_figures(credit_institution, 21, 20, 4000, 30000)])], Problems),
    Problems == [wrong_type(systemic_impact_figures)].
test(a_category_given_twice_is_outside_the_list_type) :-
    dora_ctpp_designation_input_problems([attribute(substitutability_figures, [category_substitutability_figures(credit_institution, 1, 2, 20), category_substitutability_figures(credit_institution, 1, 2, 20)])], Problems),
    Problems == [wrong_type(substitutability_figures)].
test(problems_follow_contract_order_then_unknown_keys) :-
    dora_ctpp_designation_input_problems([attribute(extra_key, 1), attribute(provider_is_part_of_a_group, maybe), attribute(dora_entity_type, bank)], Problems),
    Problems == [wrong_type(dora_entity_type), wrong_type(provider_is_part_of_a_group), unknown_key(extra_key)].
test(the_designation_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_31_1_a, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_lead_overseer_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_31_1_b, _).
test(every_vocabulary_key_is_recorded) :-
    citation_vocabulary(Vocabulary),
    member(eu_reg_2024_1502_art_5_4, Vocabulary),
    maplist(vocabulary_key_recorded, Vocabulary).
test(a_recorded_key_marks_a_clause) :-
    implements(eu_reg_2022_2554_art_31_8_iv).

test(an_integer_count_is_inside_its_type, fail) :-
    dora_ctpp_designation_input_problems([attribute(g_sii_served_count, 1)], [wrong_type(g_sii_served_count)]).
test(an_unrecorded_key_marks_nothing, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([the_verdict_term_carries_status_and_citations, the_exclusion_result_carries_its_ground, the_indicator_result_carries_its_items, the_lead_overseer_results_carry_their_authorities, the_duties_result_carries_its_duties, the_status_compounds_carry_their_lists, the_criteria_status_atoms_are_distinct, the_grounds_are_distinct, the_authority_atoms_are_distinct, the_duty_atoms_are_distinct, a_designated_atom_is_not_the_undesignated_atom, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_main_atom_beside_its_synonym_is_not_a_problem, a_term_that_is_not_a_list_is_no_profile, an_unbound_profile_is_no_profile, a_key_outside_the_contract_is_unknown, an_unbound_key_is_reported_as_given, a_float_count_is_outside_its_type, the_exempted_credit_institution_is_no_entity_type, unsure_is_no_crisp_value, a_repeated_key_is_a_duplicate_only, a_numerator_above_its_total_is_outside_the_record_type, a_category_given_twice_is_outside_the_list_type, problems_follow_contract_order_then_unknown_keys, the_designation_citation_is_recorded, the_lead_overseer_citation_is_recorded, every_vocabulary_key_is_recorded, a_recorded_key_marks_a_clause]).
cp_test_fail_names([an_integer_count_is_inside_its_type, an_unrecorded_key_marks_nothing]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
