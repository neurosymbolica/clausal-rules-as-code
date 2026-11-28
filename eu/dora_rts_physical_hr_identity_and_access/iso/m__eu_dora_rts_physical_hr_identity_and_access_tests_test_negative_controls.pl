% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_status_values/1]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_profile_for/2]).

complete_of(Subject, Result) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, Result, _).

outstanding_of(Subject, Result, Citations) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations).

required_of(Subject, Result) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    physical_hr_identity_and_access_duties_required(Profile, Result, _).

test(the_near_miss_atoms_are_status_values) :-
    dora_rts_physical_hr_identity_and_access_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues),
    member(simplified_framework_entity, StatusValues).
test(every_duty_performed_is_complete) :-
    complete_of(every_duty_performed, complete).
test(one_false_duty_is_incomplete) :-
    complete_of(segregation_of_duties_not_performed, incomplete).
test(the_gate_true_is_simplified_framework_entity) :-
    complete_of(simplified_framework_entity_with_duties, simplified_framework_entity).
test(the_gate_absent_is_asked) :-
    complete_of(gate_not_stated, indeterminate([financial_entity_is_article_16_1_entity])).
test(an_absent_duty_is_asked) :-
    complete_of(first_duty_not_stated, indeterminate([physical_and_environmental_security_policy_specified_documented_and_implemented])).
test(a_false_duty_decides_before_an_absent_one) :-
    complete_of(first_duty_not_stated_and_segregation_not_performed, incomplete).
test(an_unsure_duty_is_referred) :-
    complete_of(segregation_of_duties_unsure, needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), _)).
test(an_absent_duty_is_named_before_an_unsure_one) :-
    complete_of(segregation_unsure_and_retention_not_stated, indeterminate([retention_period_for_the_purposes_of_point_e_i_established])).
test(every_duty_performed_has_none_outstanding) :-
    outstanding_of(every_duty_performed, none_outstanding, _).
test(an_outstanding_point_cites_its_point) :-
    outstanding_of(segregation_of_duties_not_performed, outstanding([segregation_of_duties]), [cite(eu_reg_2024_1774_art_21_b)]).
test(outstanding_asks_an_absent_duty_despite_a_false_one) :-
    outstanding_of(first_duty_not_stated_and_segregation_not_performed, indeterminate([physical_and_environmental_security_policy_specified_documented_and_implemented]), []).
test(outstanding_refers_an_unsure_duty) :-
    outstanding_of(segregation_of_duties_unsure, needs_legal_review(_, _), []).
test(the_gate_false_requires_every_duty) :-
    required_of(every_duty_performed, required([_|_])).
test(an_unknown_key_is_an_input_problem) :-
    complete_of(unknown_colour_key, input_problems([unknown_key(colour)])).
test(a_repeated_gate_is_a_duplicate) :-
    complete_of(repeated_gate_key, input_problems([duplicate_key(financial_entity_is_article_16_1_entity)])).
test(an_unsure_gate_is_wrong_type) :-
    complete_of(unsure_gate_value, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(the_status_of_one_false_duty_is_incomplete) :-
    dora_rts_physical_hr_identity_and_access_profile_for(clear_desk_policy_not_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, incomplete).

test(one_false_duty_is_not_complete, fail) :-
    complete_of(segregation_of_duties_not_performed, complete).
test(every_duty_performed_is_not_incomplete, fail) :-
    complete_of(every_duty_performed, incomplete).
test(the_gate_false_is_not_simplified_framework_entity, fail) :-
    complete_of(segregation_of_duties_not_performed, simplified_framework_entity).
test(the_gate_stated_is_not_asked, fail) :-
    complete_of(every_duty_performed, indeterminate(_)).
test(an_absent_duty_is_not_complete, fail) :-
    complete_of(first_duty_not_stated, complete).
test(an_absent_duty_alone_is_not_incomplete, fail) :-
    complete_of(first_duty_not_stated, incomplete).
test(a_true_duty_is_not_referred, fail) :-
    complete_of(every_duty_performed, needs_legal_review(_, _)).
test(an_unsure_duty_with_an_absent_one_is_not_referred, fail) :-
    complete_of(segregation_unsure_and_retention_not_stated, needs_legal_review(_, _)).
test(one_false_duty_is_not_none_outstanding, fail) :-
    outstanding_of(segregation_of_duties_not_performed, none_outstanding, _).
test(an_outstanding_point_does_not_cite_its_article, fail) :-
    outstanding_of(segregation_of_duties_not_performed, outstanding(_), Citations),
    member(cite(eu_reg_2024_1774_art_21), Citations).
test(outstanding_gives_no_list_while_a_duty_is_absent, fail) :-
    outstanding_of(first_duty_not_stated_and_segregation_not_performed, outstanding(_), _).
test(a_false_duty_is_not_referred_by_outstanding, fail) :-
    outstanding_of(segregation_of_duties_not_performed, needs_legal_review(_, _), _).
test(the_gate_true_requires_nothing, fail) :-
    required_of(simplified_framework_entity_alone, required(_)).
test(a_well_formed_profile_has_no_input_problem, fail) :-
    complete_of(every_duty_performed, input_problems(_)).
test(a_repeated_gate_is_not_wrong_type, fail) :-
    complete_of(repeated_gate_key, input_problems(Problems)),
    member(wrong_type(financial_entity_is_article_16_1_entity), Problems).
test(an_unsure_judgement_is_not_an_input_problem, fail) :-
    complete_of(segregation_of_duties_unsure, input_problems(_)).
test(the_status_of_one_false_duty_is_no_other_table_status, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(clear_desk_policy_not_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, incomplete),
    dora_rts_physical_hr_identity_and_access_status(Profile, Other).

cp_test_names([the_near_miss_atoms_are_status_values, every_duty_performed_is_complete, one_false_duty_is_incomplete, the_gate_true_is_simplified_framework_entity, the_gate_absent_is_asked, an_absent_duty_is_asked, a_false_duty_decides_before_an_absent_one, an_unsure_duty_is_referred, an_absent_duty_is_named_before_an_unsure_one, every_duty_performed_has_none_outstanding, an_outstanding_point_cites_its_point, outstanding_asks_an_absent_duty_despite_a_false_one, outstanding_refers_an_unsure_duty, the_gate_false_requires_every_duty, an_unknown_key_is_an_input_problem, a_repeated_gate_is_a_duplicate, an_unsure_gate_is_wrong_type, the_status_of_one_false_duty_is_incomplete]).
cp_test_fail_names([one_false_duty_is_not_complete, every_duty_performed_is_not_incomplete, the_gate_false_is_not_simplified_framework_entity, the_gate_stated_is_not_asked, an_absent_duty_is_not_complete, an_absent_duty_alone_is_not_incomplete, a_true_duty_is_not_referred, an_unsure_duty_with_an_absent_one_is_not_referred, one_false_duty_is_not_none_outstanding, an_outstanding_point_does_not_cite_its_article, outstanding_gives_no_list_while_a_duty_is_absent, a_false_duty_is_not_referred_by_outstanding, the_gate_true_requires_nothing, a_well_formed_profile_has_no_input_problem, a_repeated_gate_is_not_wrong_type, an_unsure_judgement_is_not_an_input_problem, the_status_of_one_false_duty_is_no_other_table_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
