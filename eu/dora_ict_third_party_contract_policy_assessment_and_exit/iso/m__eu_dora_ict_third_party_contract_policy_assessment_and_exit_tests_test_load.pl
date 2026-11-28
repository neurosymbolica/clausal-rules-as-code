% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_kernel, [dora_ict_third_party_contract_policy_assessment_and_exit_input_problems/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_citations, [citation/2, implements/1]).

test(the_complete_answers_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, policy_not_required),
    dif(incomplete, policy_not_required).
test(the_outstanding_answers_are_distinct) :-
    dif(none_outstanding, policy_not_required),
    dif(outstanding([documented_exit_plan]), none_outstanding).
test(the_first_and_last_duty_atoms_are_distinct) :-
    dif(business_needs_defined_before_arrangement, realistic_and_feasible_exit_plan).
test(the_triggered_duty_atom_is_not_a_profile_key) :-
    dif(objective_intra_group_conditions, policy_specifies_objective_decisions_on_intra_group_conditions).
test(the_required_term_carries_its_duties) :-
    Result = required([business_needs_defined_before_arrangement, ex_ante_risk_assessment]),
    Result = required(Duties),
    Duties == [business_needs_defined_before_arrangement, ex_ante_risk_assessment].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([objective_intra_group_conditions]),
    Result = outstanding(Duties),
    Duties == [objective_intra_group_conditions].
test(the_indeterminate_term_carries_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([MissingKey]),
    MissingKey == financial_entity_is_article_16_1_entity.
test(the_referral_term_carries_key_citation_and_pairs) :-
    Result = needs_legal_review(open_textured(policy_specifies_renewal_process, cite(eu_reg_2024_1773_art_8_4)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, policy_specifies_renewal_process - unsure])]),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == policy_specifies_renewal_process,
    Citation == cite(eu_reg_2024_1773_art_8_4),
    Pairs == [financial_entity_is_article_16_1_entity - false, policy_specifies_renewal_process - unsure].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_ict_third_party_contract_policy_assessment_and_exit_verdict(policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]),
    Verdict = dora_ict_third_party_contract_policy_assessment_and_exit_verdict(Status, Citations),
    Status == policy_not_required,
    Citations == [cite(eu_reg_2022_2554_art_28_2)].
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_28_2, _Record).
test(the_exit_citation_is_recorded) :-
    citation(eu_reg_2024_1773_art_10, _Record).
test(the_intra_group_citation_is_recorded) :-
    implements(eu_reg_2024_1773_art_7_2).
test(a_point_citation_is_recorded) :-
    implements(eu_reg_2024_1773_art_9_2_e).
test(an_empty_profile_has_no_problem) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(policy_specifies_renewal_process, unsure)], Problems),
    Problems == [].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(unsure_on_a_fact_key_is_wrong_type) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_microenterprise, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_microenterprise)].
test(a_key_of_another_order_is_unknown) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(dora_entity_type, credit_institution)], Problems),
    Problems == [unknown_key(dora_entity_type)].

test(the_indeterminate_compound_is_not_the_bare_atom, fail) :-
    indeterminate([financial_entity_is_microenterprise]) == indeterminate.
test(a_shortened_citation_is_not_recorded, fail) :-
    citation(rts_art_7_2, _Record).

cp_test_names([the_complete_answers_are_distinct, the_outstanding_answers_are_distinct, the_first_and_last_duty_atoms_are_distinct, the_triggered_duty_atom_is_not_a_profile_key, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_carries_one_key, the_referral_term_carries_key_citation_and_pairs, the_verdict_term_carries_status_and_citations, the_gate_citation_is_recorded, the_exit_citation_is_recorded, the_intra_group_citation_is_recorded, a_point_citation_is_recorded, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, unsure_on_a_fact_key_is_wrong_type, a_key_of_another_order_is_unknown]).
cp_test_fail_names([the_indeterminate_compound_is_not_the_bare_atom, a_shortened_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
