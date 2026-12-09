% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_breach_intimation_kernel, [dpdp_breach_intimation_input_problems/2, dpdp_breach_intimation_real_day_t/2, dpdp_breach_intimation_contract_key/2]).
:- use_module(m__ind_dpdp_breach_intimation_citations, [citation/2, implements/1]).

test(the_data_principal_result_atoms_are_distinct) :-
    Atoms = [required, required_manner_not_prescribed, not_required, not_in_force],
    sort(Atoms, UniqueAtoms),
    length(Atoms, Count),
    length(UniqueAtoms, Count).
test(the_board_result_atoms_are_distinct) :-
    Atoms = [required_report_within_seventy_two_hours, required_report_within_longer_period_allowed, required_manner_not_prescribed, not_required, not_in_force],
    sort(Atoms, UniqueAtoms),
    length(Atoms, Count),
    length(UniqueAtoms, Count).
test(required_differs_from_required_manner_not_prescribed) :-
    dif(required, required_manner_not_prescribed).
test(the_two_board_report_atoms_differ) :-
    dif(required_report_within_seventy_two_hours, required_report_within_longer_period_allowed).
test(not_required_differs_from_not_in_force) :-
    dif(not_required, not_in_force).
test(the_topic_atoms_are_distinct) :-
    Atoms = [data_principal, board_initial, board_report],
    sort(Atoms, UniqueAtoms),
    length(UniqueAtoms, 3).
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([section_8_6_in_force_when_aware]),
    Result = indeterminate([MissingKey]),
    MissingKey == section_8_6_in_force_when_aware.
test(the_referral_term_carries_its_input_citation_and_pairs) :-
    Result = needs_legal_review(open_textured(acts_as_data_fiduciary, cite(in_dpdp_act_2023_s_2_i)), [inputs_relied_on([acts_as_data_fiduciary - unsure, is_personal_data_breach - true])]),
    Result = needs_legal_review(open_textured(Input, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Input == acts_as_data_fiduciary,
    CitationKey == in_dpdp_act_2023_s_2_i,
    Pairs == [acts_as_data_fiduciary - unsure, is_personal_data_breach - true],
    citation(CitationKey, _).
test(the_input_problems_term_carries_its_problems) :-
    Result = input_problems([wrong_type(aware_date)]),
    Result = input_problems([Problem]),
    Problem == wrong_type(aware_date).
test(the_content_item_term_carries_a_name_and_a_citation) :-
    Item = content_item(business_contact_for_queries, cite(in_dpdp_rules_2025_r_7_1_e)),
    Item = content_item(Name, cite(CitationKey)),
    Name == business_contact_for_queries,
    citation(CitationKey, _).
test(the_section_8_6_record_resolves) :-
    citation(in_dpdp_act_2023_s_8_6, [label - _, ref - Reference, verbatim - _]),
    Reference == 'in-dpdp-act-2023-meity-pdf#s8_6'.
test(the_section_8_6_key_is_implemented) :-
    implements(in_dpdp_act_2023_s_8_6).
test(every_result_citation_key_is_recorded) :-
    maplist(implements, [in_dpdp_act_2023_s_8_6, in_dpdp_act_2023_s_2_i, in_dpdp_act_2023_s_2_u, in_dpdp_rules_2025_r_1_4, in_dpdp_rules_2025_r_7_1, in_dpdp_rules_2025_r_7_2_a, in_dpdp_rules_2025_r_7_2_b]).
test(every_content_citation_key_is_recorded) :-
    maplist(implements, [in_dpdp_rules_2025_r_7_1_a, in_dpdp_rules_2025_r_7_1_b, in_dpdp_rules_2025_r_7_1_c, in_dpdp_rules_2025_r_7_1_d, in_dpdp_rules_2025_r_7_1_e, in_dpdp_rules_2025_r_7_2_a, in_dpdp_rules_2025_r_7_2_b_i, in_dpdp_rules_2025_r_7_2_b_ii, in_dpdp_rules_2025_r_7_2_b_iii, in_dpdp_rules_2025_r_7_2_b_iv, in_dpdp_rules_2025_r_7_2_b_v, in_dpdp_rules_2025_r_7_2_b_vi]).
test(the_contract_keys_load_in_contract_order) :-
    findall(Key - Type, dpdp_breach_intimation_contract_key(Key, Type), Pairs),
    Pairs == [section_8_6_in_force_when_aware - boolean, became_aware_date - date, acts_as_data_fiduciary - judgement, is_personal_data_breach - judgement, board_allowed_longer_period - boolean].
test(the_rule_7_start_day_is_a_real_day) :-
    dpdp_breach_intimation_real_day_t(date(2027, 5, 13), true).
test(a_thirty_first_of_april_is_not_a_real_day) :-
    dpdp_breach_intimation_real_day_t(date(2027, 4, 31), false).
test(the_day_before_rule_7_starts_orders_first) :-
    date(2027, 5, 12) @< date(2027, 5, 13).
test(a_full_good_profile_has_no_problem) :-
    findall(Problems, dpdp_breach_intimation_input_problems([attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 6, 1)), attribute(acts_as_data_fiduciary, true), attribute(is_personal_data_breach, unsure), attribute(board_allowed_longer_period, false)], Problems), Answers),
    Answers == [[]].
test(an_empty_profile_has_no_problem) :-
    dpdp_breach_intimation_input_problems([], []).
test(contract_problems_come_before_unknown_keys) :-
    dpdp_breach_intimation_input_problems([attribute(extra_fact, 1), attribute(became_aware_date, date(2027, 2, 29))], Problems),
    Problems == [wrong_type(became_aware_date), unknown_key(extra_fact)].
test(an_unbound_value_is_wrong_type) :-
    findall(Problems, dpdp_breach_intimation_input_problems([attribute(acts_as_data_fiduciary, _)], Problems), Answers),
    Answers == [[wrong_type(acts_as_data_fiduciary)]].
test(a_list_with_a_non_attribute_is_not_a_profile) :-
    dpdp_breach_intimation_input_problems([attribute(acts_as_data_fiduciary, true), stray], Problems),
    Problems == [wrong_type(profile)].
test(an_atom_is_not_a_profile) :-
    dpdp_breach_intimation_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].

test(a_status_compound_is_not_a_final_atom, fail) :-
    indeterminate([became_aware_date]) = required.
test(a_shortened_key_is_not_implemented, fail) :-
    implements(dpdp_s_8_6).
test(the_rule_7_start_day_is_not_unreal, fail) :-
    dpdp_breach_intimation_real_day_t(date(2027, 5, 13), false).
test(a_good_profile_gives_no_problem_list_with_items, fail) :-
    dpdp_breach_intimation_input_problems([attribute(section_8_6_in_force_when_aware, false)], [_|_]).

cp_test_names([the_data_principal_result_atoms_are_distinct, the_board_result_atoms_are_distinct, required_differs_from_required_manner_not_prescribed, the_two_board_report_atoms_differ, not_required_differs_from_not_in_force, the_topic_atoms_are_distinct, the_indeterminate_term_names_one_key, the_referral_term_carries_its_input_citation_and_pairs, the_input_problems_term_carries_its_problems, the_content_item_term_carries_a_name_and_a_citation, the_section_8_6_record_resolves, the_section_8_6_key_is_implemented, every_result_citation_key_is_recorded, every_content_citation_key_is_recorded, the_contract_keys_load_in_contract_order, the_rule_7_start_day_is_a_real_day, a_thirty_first_of_april_is_not_a_real_day, the_day_before_rule_7_starts_orders_first, a_full_good_profile_has_no_problem, an_empty_profile_has_no_problem, contract_problems_come_before_unknown_keys, an_unbound_value_is_wrong_type, a_list_with_a_non_attribute_is_not_a_profile, an_atom_is_not_a_profile]).
cp_test_fail_names([a_status_compound_is_not_a_final_atom, a_shortened_key_is_not_implemented, the_rule_7_start_day_is_not_unreal, a_good_profile_gives_no_problem_list_with_items]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
