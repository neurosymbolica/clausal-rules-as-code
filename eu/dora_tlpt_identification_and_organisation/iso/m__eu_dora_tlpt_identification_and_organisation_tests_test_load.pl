% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_kernel, [dora_tlpt_identification_and_organisation_input_problems/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    dora_tlpt_identification_and_organisation_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(dora_entity_type, insurance_undertaking), attribute(insurance_undertaking_activities, life_only), attribute(gross_written_premium_eur, 1500000001), attribute(tlpt_form, pooled), attribute(control_team_lead_appointed, unsure), attribute(external_testers_used, false)], Problems),
    Problems == [].
test(a_term_that_is_not_an_attribute_list_is_a_wrong_type_profile) :-
    dora_tlpt_identification_and_organisation_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_a_wrong_type_profile) :-
    dora_tlpt_identification_and_organisation_input_problems(_Unbound, Problems),
    Problems == [wrong_type(profile)].
test(a_key_of_another_order_is_an_unknown_key) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(financial_entity_is_microenterprise, true)], Problems),
    Problems == [unknown_key(financial_entity_is_microenterprise)].
test(a_float_figure_is_a_wrong_type) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(gross_written_premium_eur, 1500000000.0)], Problems),
    Problems == [wrong_type(gross_written_premium_eur)].
test(unsure_on_a_crisp_key_is_a_wrong_type) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(external_testers_used, unsure)], Problems),
    Problems == [wrong_type(external_testers_used)].
test(a_repeated_contract_key_is_a_duplicate_key_only) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(dora_entity_type, credit_institution), attribute(dora_entity_type, not_a_type)], Problems),
    Problems == [duplicate_key(dora_entity_type)].
test(contract_problems_come_before_unknown_keys) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(some_other_key, 1), attribute(tlpt_form, solo)], Problems),
    Problems == [wrong_type(tlpt_form), unknown_key(some_other_key)].
test(the_input_check_gives_exactly_one_answer) :-
    findall(Problems, dora_tlpt_identification_and_organisation_input_problems([attribute(tlpt_form, joint)], Problems), Answers),
    Answers == [[]].
test(the_identification_result_carries_its_point) :-
    Result = shall_be_required_to_perform_tlpt(point_g),
    Result = shall_be_required_to_perform_tlpt(Point),
    Point == point_g.
test(the_required_duties_term_carries_its_list) :-
    Result = required([control_team_lead_appointment, need_to_know_access_limitation]),
    Result = required([First|_]),
    First == control_team_lead_appointment.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(control_team_lead_appointed, cite(eu_reg_2025_1190_art_4_1)), [inputs_relied_on([tlpt_form - individual, control_team_lead_appointed - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]),
    Key == control_team_lead_appointed,
    Citation == eu_reg_2025_1190_art_4_1,
    Pairs == [tlpt_form - individual, control_team_lead_appointed - unsure].
test(the_indeterminate_term_holds_one_key) :-
    Result = indeterminate([dora_entity_type]),
    Result = indeterminate([Key]),
    Key == dora_entity_type.
test(the_identification_atoms_are_distinct) :-
    dif(tlpt_not_justified_on_assessment, individual_requirement_not_relevant),
    dif(individual_requirement_not_relevant, individual_requirement_awaits_decision),
    dif(individual_requirement_awaits_decision, left_to_assessment_under_article_2_1).
test(the_duty_and_selection_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(none_outstanding, complete),
    dif(selection_requirements_met, incomplete),
    dif(lead_tlpt_authority, tlpt_authority_of_the_financial_entity).
test(the_article_2_2_citation_is_recorded) :-
    citation(eu_reg_2025_1190_art_2_2, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_article_8_2_citation_is_recorded) :-
    citation(eu_reg_2025_1190_art_8_2, _Record).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2025_1190_art_7_2).

test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_a_wrong_type_profile, an_unbound_profile_is_a_wrong_type_profile, a_key_of_another_order_is_an_unknown_key, a_float_figure_is_a_wrong_type, unsure_on_a_crisp_key_is_a_wrong_type, a_repeated_contract_key_is_a_duplicate_key_only, contract_problems_come_before_unknown_keys, the_input_check_gives_exactly_one_answer, the_identification_result_carries_its_point, the_required_duties_term_carries_its_list, the_referral_term_destructures, the_indeterminate_term_holds_one_key, the_identification_atoms_are_distinct, the_duty_and_selection_atoms_are_distinct, the_article_2_2_citation_is_recorded, the_article_8_2_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([the_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
