% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_change_management_dora_rts_change_management, [dora_rts_change_management_status/2, dora_rts_change_management_status_values/1, ict_change_management_duties_required/3, ict_change_management_duties_complete/3, ict_change_management_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_change_management_fixtures, [dora_rts_change_management_profile_for/2]).

complete_answer(Subject, Result) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    ict_change_management_duties_complete(Profile, Result, _).

required_answer(Subject, Result) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    ict_change_management_duties_required(Profile, Result, _).

outstanding_answer(Subject, Result) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    ict_change_management_duties_outstanding(Profile, Result, _).

test(the_status_table_holds_each_final_atom) :-
    dora_rts_change_management_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues),
    member(simplified_framework_entity, StatusValues).
test(duplicate_and_unknown_keys_are_refused) :-
    complete_answer(duplicate_and_unknown_keys, input_problems([duplicate_key(dora_entity_type), unknown_key(entity_size_band)])).
test(not_an_attribute_list_is_refused) :-
    complete_answer(not_an_attribute_list, input_problems([wrong_type(profile)])).
test(an_article_16_1_entity_is_a_simplified_framework_entity) :-
    complete_answer(article_16_1_entity, simplified_framework_entity).
test(the_gate_false_control_is_complete) :-
    complete_answer(article_16_1_entity_control, complete).
test(an_absent_gate_is_named) :-
    complete_answer(gate_absent, indeterminate([financial_entity_is_article_16_1_entity])).
test(one_duty_not_performed_is_incomplete) :-
    complete_answer(credit_institution_one_not_performed, incomplete).
test(a_tested_central_counterparty_is_complete) :-
    complete_answer(central_counterparty_tested_after_significant_changes, complete).
test(a_central_counterparty_without_involvement_is_incomplete) :-
    complete_answer(central_counterparty_parties_not_involved, incomplete).
test(no_significant_changes_completes_a_central_counterparty) :-
    complete_answer(central_counterparty_no_significant_changes, complete).
test(significant_changes_untested_name_the_testing_key) :-
    complete_answer(central_counterparty_significant_changes_untested, indeterminate([ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions])).
test(significant_changes_with_the_type_absent_name_the_type) :-
    complete_answer(entity_type_absent_significant_changes, indeterminate([dora_entity_type])).
test(no_significant_changes_with_the_type_absent_is_complete) :-
    complete_answer(entity_type_absent_no_significant_changes, complete).
test(a_false_testing_duty_makes_the_type_decide_alone) :-
    complete_answer(false_testing_with_entity_type_absent, indeterminate([dora_entity_type])).
test(without_significant_changes_the_first_duty_key_is_named) :-
    complete_answer(false_testing_without_significant_changes, indeterminate([change_procedures_verify_whether_ict_security_requirements_met])).
test(an_unsure_judgement_goes_to_a_lawyer) :-
    complete_answer(quality_assurance_unsure, needs_legal_review(open_textured(change_roles_described_for_effective_quality_assurance, cite(eu_reg_2024_1774_art_17_1)), [inputs_relied_on(_)])).
test(a_central_counterparty_after_significant_changes_must_involve_parties) :-
    required_answer(central_counterparty_tested_after_significant_changes, required(Duties)),
    member(central_counterparty_involvement_of_parties_in_testing, Duties).
test(without_significant_changes_thirteen_duties_are_required) :-
    required_answer(central_counterparty_no_significant_changes, required(Duties)),
    length(Duties, 13).
test(required_asks_the_type_when_the_trigger_is_true) :-
    required_answer(entity_type_absent_significant_changes, indeterminate([dora_entity_type])).
test(untested_depository_has_the_testing_outstanding) :-
    outstanding_answer(central_securities_depository_testing_not_performed, outstanding([stringent_testing_after_significant_changes])).
test(tested_depository_is_none_outstanding) :-
    outstanding_answer(central_securities_depository_testing_performed, none_outstanding).
test(the_status_of_one_not_performed_is_incomplete) :-
    dora_rts_change_management_profile_for(credit_institution_one_not_performed, Profile),
    dora_rts_change_management_status(Profile, incomplete).

test(a_well_formed_profile_is_not_refused, fail) :-
    complete_answer(credit_institution_all_performed, input_problems(_)).
test(the_gate_false_is_not_a_simplified_framework_entity, fail) :-
    complete_answer(article_16_1_entity_control, simplified_framework_entity).
test(a_stated_gate_is_not_named, fail) :-
    complete_answer(credit_institution_all_performed, indeterminate(_)).
test(all_duties_performed_is_not_incomplete, fail) :-
    complete_answer(credit_institution_all_performed, incomplete).
test(a_central_counterparty_without_involvement_is_not_complete, fail) :-
    complete_answer(central_counterparty_parties_not_involved, complete).
test(significant_changes_untested_are_not_complete, fail) :-
    complete_answer(central_counterparty_significant_changes_untested, complete).
test(no_significant_changes_never_ask_the_type, fail) :-
    complete_answer(entity_type_absent_no_significant_changes, indeterminate(_)).
test(without_significant_changes_the_type_is_not_named, fail) :-
    complete_answer(false_testing_without_significant_changes, indeterminate([dora_entity_type])).
test(a_true_judgement_does_not_go_to_a_lawyer, fail) :-
    complete_answer(credit_institution_all_performed, needs_legal_review(_, _)).
test(without_significant_changes_no_involvement_is_required, fail) :-
    required_answer(central_counterparty_no_significant_changes, required(Duties)),
    member(central_counterparty_involvement_of_parties_in_testing, Duties).
test(a_central_counterparty_is_not_required_the_depository_involvement, fail) :-
    required_answer(central_counterparty_tested_after_significant_changes, required(Duties)),
    member(central_securities_depository_involvement_of_parties_in_testing, Duties).
test(required_does_not_ask_the_type_when_the_trigger_is_false, fail) :-
    required_answer(entity_type_absent_no_significant_changes, indeterminate(_)).
test(tested_depository_has_nothing_outstanding, fail) :-
    outstanding_answer(central_securities_depository_testing_performed, outstanding(_)).
test(the_status_of_one_not_performed_is_not_complete, fail) :-
    dora_rts_change_management_profile_for(credit_institution_one_not_performed, Profile),
    dora_rts_change_management_status(Profile, complete).

cp_test_names([the_status_table_holds_each_final_atom, duplicate_and_unknown_keys_are_refused, not_an_attribute_list_is_refused, an_article_16_1_entity_is_a_simplified_framework_entity, the_gate_false_control_is_complete, an_absent_gate_is_named, one_duty_not_performed_is_incomplete, a_tested_central_counterparty_is_complete, a_central_counterparty_without_involvement_is_incomplete, no_significant_changes_completes_a_central_counterparty, significant_changes_untested_name_the_testing_key, significant_changes_with_the_type_absent_name_the_type, no_significant_changes_with_the_type_absent_is_complete, a_false_testing_duty_makes_the_type_decide_alone, without_significant_changes_the_first_duty_key_is_named, an_unsure_judgement_goes_to_a_lawyer, a_central_counterparty_after_significant_changes_must_involve_parties, without_significant_changes_thirteen_duties_are_required, required_asks_the_type_when_the_trigger_is_true, untested_depository_has_the_testing_outstanding, tested_depository_is_none_outstanding, the_status_of_one_not_performed_is_incomplete]).
cp_test_fail_names([a_well_formed_profile_is_not_refused, the_gate_false_is_not_a_simplified_framework_entity, a_stated_gate_is_not_named, all_duties_performed_is_not_incomplete, a_central_counterparty_without_involvement_is_not_complete, significant_changes_untested_are_not_complete, no_significant_changes_never_ask_the_type, without_significant_changes_the_type_is_not_named, a_true_judgement_does_not_go_to_a_lawyer, without_significant_changes_no_involvement_is_required, a_central_counterparty_is_not_required_the_depository_involvement, required_does_not_ask_the_type_when_the_trigger_is_false, tested_depository_has_nothing_outstanding, the_status_of_one_not_performed_is_not_complete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
