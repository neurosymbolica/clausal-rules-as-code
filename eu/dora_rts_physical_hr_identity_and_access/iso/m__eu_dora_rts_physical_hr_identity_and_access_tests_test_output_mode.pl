% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, decide_dora_rts_physical_hr_identity_and_access/2, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_checklist/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_profile_for/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).

fixed_citations([cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_2), cite(eu_reg_2024_1774_art_19), cite(eu_reg_2024_1774_art_20_1), cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_21)]).

same_citation_set(Citations, Expected) :-
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).

fixed_citation_set(Citations) :-
    fixed_citations(Fixed),
    same_citation_set(Citations, Fixed).

required_answers(Subject, Answers) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_required(Profile, Result, Citations), Answers).

complete_answers(Subject, Answers) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_complete(Profile, Result, Citations), Answers).

outstanding_answers(Subject, Answers) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations), Answers).

test(required_lists_all_thirty_six_duties_in_duty_order) :-
    required_answers(every_duty_performed, [required(Duties) - Citations]),
    length(Duties, 36),
    Duties = [physical_and_environmental_security_policy, physical_security_policy_design_basis|_],
    last(Duties, automated_privileged_access_management),
    fixed_citation_set(Citations).
test(required_reads_no_judgement) :-
    required_answers(clear_desk_policy_not_performed, [required(Duties) - _]),
    length(Duties, 36).
test(required_with_the_gate_true) :-
    required_answers(simplified_framework_entity_alone, Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(required_with_the_gate_absent) :-
    required_answers(gate_not_stated, Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(required_checks_a_present_duty_key) :-
    required_answers(numeric_duty_value, Answers),
    Answers == [input_problems([wrong_type(access_control_policy_contains_segregation_of_duties)]) - []].
test(every_duty_performed_is_complete) :-
    complete_answers(every_duty_performed, [complete - Citations]),
    fixed_citation_set(Citations).
test(a_false_duty_is_incomplete_with_the_fixed_citations) :-
    complete_answers(clear_desk_policy_not_performed, [incomplete - Citations]),
    fixed_citation_set(Citations).
test(a_false_duty_of_article_20_is_incomplete) :-
    complete_answers(identity_records_not_performed, [incomplete - Citations]),
    fixed_citation_set(Citations).
test(complete_with_the_gate_true) :-
    complete_answers(simplified_framework_entity_with_duties, Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(complete_with_the_gate_absent) :-
    complete_answers(gate_not_stated, Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(complete_names_the_first_absent_duty) :-
    complete_answers(first_duty_not_stated, Answers),
    Answers == [indeterminate([physical_and_environmental_security_policy_specified_documented_and_implemented]) - []].
test(complete_names_the_last_absent_duty) :-
    complete_answers(last_duty_not_stated, Answers),
    Answers == [indeterminate([automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate]) - []].
test(a_false_duty_decides_complete_before_an_absent_one) :-
    complete_answers(first_duty_not_stated_and_segregation_not_performed, [incomplete - Citations]),
    fixed_citation_set(Citations).
test(complete_refers_an_unsure_duty) :-
    complete_answers(segregation_of_duties_unsure, [needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on(Pairs)]) - []]),
    length(Pairs, 37).
test(complete_names_an_absent_duty_before_an_unsure_one) :-
    complete_answers(segregation_unsure_and_retention_not_stated, Answers),
    Answers == [indeterminate([retention_period_for_the_purposes_of_point_e_i_established]) - []].
test(a_false_duty_decides_complete_before_an_unsure_one) :-
    complete_answers(segregation_unsure_and_clear_desk_not_performed, [incomplete - _]).
test(none_outstanding_with_the_fixed_citations) :-
    outstanding_answers(every_duty_performed, [none_outstanding - Citations]),
    fixed_citation_set(Citations).
test(one_outstanding_duty_of_article_19) :-
    outstanding_answers(reporting_channels_not_performed, Answers),
    Answers == [outstanding([staff_aware_of_reporting_channels]) - [cite(eu_reg_2024_1774_art_19_b_ii)]].
test(a_closing_subparagraph_duty_cites_its_paragraph) :-
    outstanding_answers(identity_records_not_performed, Answers),
    Answers == [outstanding([records_of_identity_assignments]) - [cite(eu_reg_2024_1774_art_20_2)]].
test(several_outstanding_duties_in_duty_order) :-
    outstanding_answers(several_duties_not_performed, [outstanding(Duties) - Citations]),
    Duties == [clear_desk_policy_for_papers, segregation_of_duties, retention_period_for_point_e_i, dedicated_administrative_accounts],
    same_citation_set(Citations, [cite(eu_reg_2024_1774_art_18_2_e_i), cite(eu_reg_2024_1774_art_21_b), cite(eu_reg_2024_1774_art_21)]).
test(every_duty_outstanding) :-
    outstanding_answers(every_duty_not_performed, [outstanding(Duties) - _]),
    length(Duties, 36).
test(outstanding_with_the_gate_true) :-
    outstanding_answers(simplified_framework_entity_with_duties, Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(a_false_duty_does_not_end_outstanding) :-
    outstanding_answers(first_duty_not_stated_and_segregation_not_performed, Answers),
    Answers == [indeterminate([physical_and_environmental_security_policy_specified_documented_and_implemented]) - []].
test(outstanding_refers_an_unsure_duty_despite_a_false_one) :-
    outstanding_answers(segregation_unsure_and_clear_desk_not_performed, [needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on(_)]) - []]).
test(outstanding_names_an_absent_duty_before_an_unsure_one) :-
    outstanding_answers(segregation_unsure_and_retention_not_stated, Answers),
    Answers == [indeterminate([retention_period_for_the_purposes_of_point_e_i_established]) - []].
test(a_repeated_gate_is_a_duplicate_in_every_query) :-
    Expected = [input_problems([duplicate_key(financial_entity_is_article_16_1_entity)]) - []],
    required_answers(repeated_gate_key, Expected),
    complete_answers(repeated_gate_key, Expected),
    outstanding_answers(repeated_gate_key, Expected).
test(an_unsure_gate_is_wrong_type) :-
    complete_answers(unsure_gate_value, Answers),
    Answers == [input_problems([wrong_type(financial_entity_is_article_16_1_entity)]) - []].
test(an_unknown_key_is_named) :-
    outstanding_answers(unknown_colour_key, Answers),
    Answers == [input_problems([unknown_key(colour)]) - []].
test(a_non_list_profile_is_refused) :-
    complete_answers(profile_not_a_list, Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(problems_come_in_the_order_the_input_check_fixes) :-
    findall(Problems, dora_rts_physical_hr_identity_and_access_input_problems([attribute(colour, red), attribute(access_control_policy_contains_segregation_of_duties, 2), attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_article_16_1_entity, true), attribute(size, big), attribute(colour, blue)], Problems), Answers),
    Answers == [[duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(access_control_policy_contains_segregation_of_duties), unknown_key(colour), unknown_key(size)]].
test(the_verdict_carries_a_citation) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(complete, [_FirstCitation|_OtherCitations])).
test(the_status_is_read_out) :-
    dora_rts_physical_hr_identity_and_access_profile_for(segregation_of_duties_not_performed, Profile),
    findall(Status, dora_rts_physical_hr_identity_and_access_status(Profile, Status), Statuses),
    Statuses == [incomplete].
test(the_checklist_starts_with_the_gate_row) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, [item(simplified_framework_gate, met, cite(eu_reg_2022_2554_art_16_1))|Items]),
    length(Items, 36).
test(the_checklist_marks_a_false_duty_unmet) :-
    dora_rts_physical_hr_identity_and_access_profile_for(segregation_of_duties_not_performed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, Items),
    member(item(segregation_of_duties, unmet(access_control_policy_contains_segregation_of_duties), cite(eu_reg_2024_1774_art_21_b)), Items).

cp_test_names([required_lists_all_thirty_six_duties_in_duty_order, required_reads_no_judgement, required_with_the_gate_true, required_with_the_gate_absent, required_checks_a_present_duty_key, every_duty_performed_is_complete, a_false_duty_is_incomplete_with_the_fixed_citations, a_false_duty_of_article_20_is_incomplete, complete_with_the_gate_true, complete_with_the_gate_absent, complete_names_the_first_absent_duty, complete_names_the_last_absent_duty, a_false_duty_decides_complete_before_an_absent_one, complete_refers_an_unsure_duty, complete_names_an_absent_duty_before_an_unsure_one, a_false_duty_decides_complete_before_an_unsure_one, none_outstanding_with_the_fixed_citations, one_outstanding_duty_of_article_19, a_closing_subparagraph_duty_cites_its_paragraph, several_outstanding_duties_in_duty_order, every_duty_outstanding, outstanding_with_the_gate_true, a_false_duty_does_not_end_outstanding, outstanding_refers_an_unsure_duty_despite_a_false_one, outstanding_names_an_absent_duty_before_an_unsure_one, a_repeated_gate_is_a_duplicate_in_every_query, an_unsure_gate_is_wrong_type, an_unknown_key_is_named, a_non_list_profile_is_refused, problems_come_in_the_order_the_input_check_fixes, the_verdict_carries_a_citation, the_status_is_read_out, the_checklist_starts_with_the_gate_row, the_checklist_marks_a_false_duty_unmet]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
