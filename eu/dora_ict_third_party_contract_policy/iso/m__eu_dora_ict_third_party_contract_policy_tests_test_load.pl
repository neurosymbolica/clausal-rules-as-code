% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_kernel, [dora_ict_third_party_contract_policy_input_problems/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_citations, [citation/2, implements/1]).

test(the_article_28_2_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_28_2, _Record).
test(the_rts_article_4_point_f_citation_is_recorded) :-
    citation(eu_reg_2024_1773_art_4_f, _Record).
test(the_citation_record_carries_label_ref_and_verbatim) :-
    citation(eu_reg_2024_1773_art_3_1, Record),
    Record = [label - Label, ref - Reference, verbatim - Verbatim],
    atom(Label),
    atom(Reference),
    atom(Verbatim).
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2024_1773_art_2).
test(the_twelve_fixed_paragraph_keys_are_recorded) :-
    maplist(implements, [eu_reg_2022_2554_art_28_2, eu_reg_2024_1773_art_1, eu_reg_2024_1773_art_2, eu_reg_2024_1773_art_3_1, eu_reg_2024_1773_art_3_2, eu_reg_2024_1773_art_3_3, eu_reg_2024_1773_art_3_4, eu_reg_2024_1773_art_3_5, eu_reg_2024_1773_art_3_6, eu_reg_2024_1773_art_3_7, eu_reg_2024_1773_art_3_8, eu_reg_2024_1773_art_4]).
test(the_result_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, none_outstanding),
    dif(complete, policy_not_required),
    dif(incomplete, none_outstanding),
    dif(incomplete, policy_not_required),
    dif(none_outstanding, policy_not_required).
test(the_duty_atoms_are_distinct) :-
    dif(strategy_on_ict_third_party_risk, group_application_of_policy),
    dif(group_application_of_policy, lifecycle_exit_strategies_and_termination_processes).
test(the_required_term_carries_its_duties) :-
    Result = required([strategy_on_ict_third_party_risk, policy_included_in_strategy]),
    Result = required(Duties),
    Duties == [strategy_on_ict_third_party_risk, policy_included_in_strategy].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([reporting_frequency]),
    Result = outstanding(Duties),
    Duties == [reporting_frequency].
test(the_indeterminate_term_carries_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([MissingKey]),
    MissingKey == financial_entity_is_article_16_1_entity.
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(policy_sets_out_reporting_frequency, cite(eu_reg_2024_1773_art_3_5)), [inputs_relied_on([policy_sets_out_reporting_frequency - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == policy_sets_out_reporting_frequency,
    CitationKey == eu_reg_2024_1773_art_3_5,
    Pairs == [policy_sets_out_reporting_frequency - unsure],
    citation(CitationKey, _Record).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_ict_third_party_contract_policy_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(policy_sets_out_reporting_frequency, unsure)],
    findall(Problems, dora_ict_third_party_contract_policy_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_an_attribute_list_is_wrong_type) :-
    findall(Problems, dora_ict_third_party_contract_policy_input_problems(not_a_list, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type) :-
    findall(Problems, dora_ict_third_party_contract_policy_input_problems(_Profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_fact_key_given_unsure_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(financial_entity_is_microenterprise, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_microenterprise)].
test(a_key_of_another_order_is_unknown) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(dora_entity_type, credit_institution)], Problems),
    Problems == [unknown_key(dora_entity_type)].
test(a_repeated_contract_key_is_a_duplicate_only) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(financial_entity_is_microenterprise, maybe), attribute(financial_entity_is_microenterprise, false)], Problems),
    Problems == [duplicate_key(financial_entity_is_microenterprise)].
test(contract_problems_come_before_unknown_keys) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(dora_entity_type, x), attribute(financial_entity_is_microenterprise, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_microenterprise), unknown_key(dora_entity_type)].
test(an_unbound_key_is_unknown_as_given) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(a_well_formed_fact_gives_the_empty_list) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(financial_entity_is_microenterprise, true)], []).

test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2024_1773_art_99).
test(a_well_formed_profile_is_not_wrong_type, fail) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(financial_entity_is_microenterprise, true)], [wrong_type(financial_entity_is_microenterprise)]).

cp_test_names([the_article_28_2_citation_is_recorded, the_rts_article_4_point_f_citation_is_recorded, the_citation_record_carries_label_ref_and_verbatim, the_provenance_marker_holds_for_a_recorded_key, the_twelve_fixed_paragraph_keys_are_recorded, the_result_atoms_are_distinct, the_duty_atoms_are_distinct, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_carries_one_key, the_referral_term_carries_reason_and_context, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_wrong_type, an_unbound_profile_is_wrong_type, a_fact_key_given_unsure_is_wrong_type, a_key_of_another_order_is_unknown, a_repeated_contract_key_is_a_duplicate_only, contract_problems_come_before_unknown_keys, an_unbound_key_is_unknown_as_given, a_well_formed_fact_gives_the_empty_list]).
cp_test_fail_names([the_provenance_marker_fails_for_an_unrecorded_key, a_well_formed_profile_is_not_wrong_type]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
