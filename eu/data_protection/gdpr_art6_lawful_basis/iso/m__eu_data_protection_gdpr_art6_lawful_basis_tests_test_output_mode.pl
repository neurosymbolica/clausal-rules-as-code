% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_gdpr_art6_lawful_basis, [lawful_basis_status/4, purpose_compatibility/4, decide_gdpr_art6_lawful_basis/2, gdpr_art6_lawful_basis_status/2, gdpr_art6_lawful_basis_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_fixtures, [gdpr_art6_lawful_basis_profile_for/2]).

statement(Value, attested(Value, attestation(controller_host, stated_on_2026_11_30, stated_reason, none))).

lawful_answer_term(Profile, answer(Result, Basis, Citations)) :-
    lawful_basis_status(Profile, Result, Basis, Citations).

purpose_answer_term(Profile, answer(Result, Basis, Citations)) :-
    purpose_compatibility(Profile, Result, Basis, Citations).

lawful_answer(Profile, Result, Basis, SortedCitations) :-
    findall(Answer, lawful_answer_term(Profile, Answer), [answer(Result, Basis, Citations)]),
    sort(Citations, SortedCitations).

purpose_answer(Profile, Result, Basis, SortedCitations) :-
    findall(Answer, purpose_answer_term(Profile, Answer), [answer(Result, Basis, Citations)]),
    sort(Citations, SortedCitations).

fixture_lawful_answer(Subject, Profile, Result, Basis, Citations) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    lawful_answer(Profile, Result, Basis, Citations).

fixture_purpose_answer(Subject, Result, Basis, Citations) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    purpose_answer(Profile, Result, Basis, Citations).

test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    findall(Status, gdpr_art6_lawful_basis_status(Profile, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    decide_gdpr_art6_lawful_basis(Profile, gdpr_art6_lawful_basis_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(point_a_holds_and_copies_the_consent_statement) :-
    fixture_lawful_answer(consent_claimed_attested_true, Profile, Result, Basis, Citations),
    member(attribute(consent_given_and_conditions_met, Statement), Profile),
    Result == eligible,
    Basis == [outside_fact(consent_given_and_conditions_met, Statement)],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_a)].
test(point_b_holds) :-
    fixture_lawful_answer(contract_claimed_necessary, _, Result, Basis, Citations),
    Result == eligible,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)].
test(point_c_holds_with_its_law_and_cites_article_6_3) :-
    fixture_lawful_answer(legal_obligation_claimed_with_law, Profile, Result, Basis, Citations),
    member(attribute(legal_obligation_laid_down_by_law, Statement), Profile),
    Result == eligible,
    Basis == [outside_fact(legal_obligation_laid_down_by_law, Statement)],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_c), cite(eu_reg_2016_679_art_6_3)].
test(point_d_holds) :-
    fixture_lawful_answer(vital_interests_claimed_necessary, _, Result, Basis, Citations),
    Result == eligible,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_d)].
test(point_e_holds_with_its_law_and_cites_article_6_3) :-
    fixture_lawful_answer(public_interest_task_claimed_with_law, Profile, Result, Basis, Citations),
    member(attribute(public_interest_task_laid_down_by_law, Statement), Profile),
    Result == eligible,
    Basis == [outside_fact(public_interest_task_laid_down_by_law, Statement)],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_e), cite(eu_reg_2016_679_art_6_3)].
test(point_f_holds_and_cites_the_last_subparagraph) :-
    fixture_lawful_answer(legitimate_interests_claimed_not_overridden, _, Result, Basis, Citations),
    Result == eligible,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_f), cite(eu_reg_2016_679_art_6_1_second_subpara)].
test(point_f_holding_flags_the_child_then_the_special_category) :-
    fixture_lawful_answer(legitimate_interests_with_child_and_special_category, Profile, Result, Basis, Citations),
    member(attribute(child_data_subject, Child), Profile),
    member(attribute(special_category, Special), Profile),
    Result == eligible,
    Basis == [flagged(child_data_subject, Child), flagged(special_category, Special)],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_f), cite(eu_reg_2016_679_art_6_1_second_subpara)].
test(every_way_that_holds_is_cited) :-
    lawful_answer([attribute(contract_necessary, true), attribute(vital_interests_necessary, true)], Result, Basis, Citations),
    Result == eligible,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b), cite(eu_reg_2016_679_art_6_1_d)].
test(a_way_that_holds_decides_whatever_is_unsure_or_absent) :-
    lawful_answer([attribute(contract_necessary, true), attribute(vital_interests_necessary, unsure)], Result, Basis, Citations),
    Result == eligible,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)].
test(the_child_is_not_flagged_when_point_f_does_not_hold) :-
    statement(true, Child),
    lawful_answer([attribute(contract_necessary, true), attribute(child_data_subject, Child)], Result, Basis, _),
    Result == eligible,
    Basis == [].
test(a_special_category_is_flagged_on_any_eligible_answer) :-
    statement(true, Special),
    lawful_answer([attribute(contract_necessary, true), attribute(special_category, Special)], Result, Basis, Citations),
    Result == eligible,
    Basis == [flagged(special_category, Special)],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)].
test(a_special_category_attested_false_is_not_flagged) :-
    statement(false, Special),
    lawful_answer([attribute(contract_necessary, true), attribute(special_category, Special)], eligible, Basis, _),
    Basis == [].
test(point_a_fails_and_copies_the_false_statement) :-
    fixture_lawful_answer(consent_claimed_attested_false, Profile, Result, Basis, Citations),
    member(attribute(consent_given_and_conditions_met, Statement), Profile),
    Result == ineligible,
    Basis == [outside_fact(consent_given_and_conditions_met, Statement)],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_a)].
test(point_c_fails_on_its_law_and_cites_article_6_3) :-
    fixture_lawful_answer(legal_obligation_claimed_without_law, Profile, Result, Basis, Citations),
    member(attribute(legal_obligation_laid_down_by_law, Statement), Profile),
    Result == ineligible,
    Basis == [outside_fact(legal_obligation_laid_down_by_law, Statement)],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_c), cite(eu_reg_2016_679_art_6_3)].
test(point_c_fails_on_necessity_without_article_6_3) :-
    fixture_lawful_answer(legal_obligation_claimed_not_necessary, _, Result, Basis, Citations),
    Result == ineligible,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_c)].
test(point_e_fails_on_its_law) :-
    fixture_lawful_answer(public_interest_task_claimed_without_law, Profile, Result, Basis, Citations),
    member(attribute(public_interest_task_laid_down_by_law, Statement), Profile),
    Result == ineligible,
    Basis == [outside_fact(public_interest_task_laid_down_by_law, Statement)],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_e), cite(eu_reg_2016_679_art_6_3)].
test(point_f_fails_for_a_public_authority_and_cites_the_last_subparagraph) :-
    fixture_lawful_answer(legitimate_interests_claimed_public_authority, _, Result, Basis, Citations),
    Result == ineligible,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_f), cite(eu_reg_2016_679_art_6_1_second_subpara)].
test(point_f_fails_on_the_balance) :-
    fixture_lawful_answer(legitimate_interests_claimed_overridden, _, Result, Basis, Citations),
    Result == ineligible,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_f)].
test(every_way_ruled_out_cites_every_point) :-
    fixture_lawful_answer(every_way_ruled_out, Profile, Result, Basis, Citations),
    member(attribute(consent_given_and_conditions_met, Statement), Profile),
    Result == ineligible,
    Basis == [outside_fact(consent_given_and_conditions_met, Statement)],
    Citations == [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_a), cite(eu_reg_2016_679_art_6_1_b), cite(eu_reg_2016_679_art_6_1_c), cite(eu_reg_2016_679_art_6_1_d), cite(eu_reg_2016_679_art_6_1_e), cite(eu_reg_2016_679_art_6_1_f)].
test(an_ineligible_answer_carries_no_flag) :-
    statement(true, Special),
    lawful_answer([attribute(basis_claimed, contract), attribute(contract_necessary, false), attribute(special_category, Special)], Result, Basis, _),
    Result == ineligible,
    Basis == [].
test(step_3a_the_empty_profile_names_contract_necessary) :-
    fixture_lawful_answer(empty_profile, _, Result, Basis, Citations),
    Result == indeterminate([contract_necessary]),
    Basis == [],
    Citations == [].
test(step_3a_a_missing_crisp_key_of_point_f_is_named) :-
    lawful_answer([attribute(basis_claimed, legitimate_interests), attribute(legitimate_interests_pursued, true), attribute(interests_overridden, false)], Result, [], []),
    Result == indeterminate([processing_by_public_authority_in_its_tasks]).
test(step_3b_a_one_step_statement_is_referred_before_a_missing_judgement) :-
    fixture_lawful_answer(one_step_statement_before_missing_judgement, _, Result, Basis, Citations),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_6_1_a), cite(consent_basis_statement)), [resolution(cite(consent_basis_statement), not_attempted), inputs_relied_on([consent_given_and_conditions_met - absent])]),
    Basis == [],
    Citations == [].
test(step_4_the_missing_judgement_of_a_two_key_way) :-
    fixture_lawful_answer(missing_judgement_of_two_key_way, _, Result, [], []),
    Result == indeterminate([legal_obligation_necessary]).
test(step_4_a_missing_key_is_named_before_an_unsure_one) :-
    statement(false, Consent),
    lawful_answer([attribute(consent_given_and_conditions_met, Consent), attribute(contract_necessary, unsure), attribute(vital_interests_necessary, false), attribute(public_interest_task_necessary, false), attribute(legitimate_interests_pursued, false)], Result, [], []),
    Result == indeterminate([legal_obligation_necessary]).
test(step_5_an_absent_law_statement_is_referred_before_an_unsure_judgement) :-
    fixture_lawful_answer(absent_law_statement_before_unsure_judgement, _, Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_6_3), cite(public_interest_task_law_statement)), [resolution(cite(public_interest_task_law_statement), not_attempted), inputs_relied_on([public_interest_task_laid_down_by_law - absent])]).
test(step_5_the_legal_obligation_statement_is_referred) :-
    lawful_answer([attribute(basis_claimed, legal_obligation), attribute(legal_obligation_necessary, unsure)], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_6_3), cite(legal_obligation_law_statement)), [resolution(cite(legal_obligation_law_statement), not_attempted), inputs_relied_on([legal_obligation_laid_down_by_law - absent])]).
test(step_6_an_unsure_contract_necessity_is_referred) :-
    fixture_lawful_answer(unsure_contract_necessity, _, Result, Basis, Citations),
    Result == needs_legal_review(open_textured(contract_necessary, cite(eu_reg_2016_679_art_6_1_b)), [inputs_relied_on([basis_claimed - contract, contract_necessary - unsure])]),
    Basis == [],
    Citations == [].
test(step_6_an_unsure_balance_carries_the_child) :-
    fixture_lawful_answer(unsure_balance_with_child, Profile, Result, [], []),
    member(attribute(child_data_subject, Child), Profile),
    Result == needs_legal_review(open_textured(interests_overridden, cite(eu_reg_2016_679_art_6_1_f)), [inputs_relied_on([basis_claimed - legitimate_interests, processing_by_public_authority_in_its_tasks - false, legitimate_interests_pursued - true, interests_overridden - unsure, child_data_subject - Child])]).
test(step_6_pairs_of_all_six_ways_in_root_order) :-
    statement(false, Consent),
    statement(true, Child),
    statement(true, Special),
    lawful_answer([attribute(child_data_subject, Child), attribute(legitimate_interests_pursued, false), attribute(consent_given_and_conditions_met, Consent), attribute(contract_necessary, unsure), attribute(legal_obligation_necessary, false), attribute(vital_interests_necessary, false), attribute(public_interest_task_necessary, false), attribute(special_category, Special)], Result, [], []),
    Result == needs_legal_review(open_textured(contract_necessary, cite(eu_reg_2016_679_art_6_1_b)), [inputs_relied_on([consent_given_and_conditions_met - Consent, contract_necessary - unsure, legal_obligation_necessary - false, vital_interests_necessary - false, public_interest_task_necessary - false, legitimate_interests_pursued - false, child_data_subject - Child])]).
test(step_6_the_first_unsure_judgement_in_root_order) :-
    lawful_answer([attribute(basis_claimed, public_interest_task), attribute(public_interest_task_necessary, unsure), attribute(public_interest_task_laid_down_by_law, attested(true, attestation(controller_host, stated_on_2026_11_30, stated_reason, none)))], Result, [], []),
    Result = needs_legal_review(open_textured(public_interest_task_necessary, cite(eu_reg_2016_679_art_6_1_e)), _).
test(a_duplicate_key_answers_with_input_problems) :-
    fixture_lawful_answer(duplicate_key_profile, _, Result, Basis, Citations),
    Result == input_problems([duplicate_key(contract_necessary)]),
    Basis == [],
    Citations == [].
test(a_three_argument_attestation_answers_with_input_problems) :-
    fixture_lawful_answer(three_argument_attestation, _, Result, [], []),
    Result == input_problems([wrong_type(consent_given_and_conditions_met)]).
test(step_7_no_new_purpose_does_not_engage_the_test) :-
    fixture_purpose_answer(further_processing_not_new_purpose, Result, Basis, Citations),
    Result == compatibility_test_not_engaged,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_4)].
test(step_7_an_absent_new_purpose_is_named) :-
    fixture_purpose_answer(todo_baseline_subject, Result, [], []),
    Result == indeterminate([new_purpose_processing]).
test(step_7a_a_factor_left_out_cites_every_point_of_article_6_4) :-
    fixture_purpose_answer(further_processing_factor_left_out, Result, Basis, Citations),
    Result == compatibility_not_ascertained,
    Basis == [],
    Citations == [cite(eu_reg_2016_679_art_6_4), cite(eu_reg_2016_679_art_6_4_a), cite(eu_reg_2016_679_art_6_4_b), cite(eu_reg_2016_679_art_6_4_c), cite(eu_reg_2016_679_art_6_4_d), cite(eu_reg_2016_679_art_6_4_e)].
test(step_7a_does_not_read_an_absent_judgement) :-
    purpose_answer([attribute(new_purpose_processing, true), attribute(collection_context_taken_into_account, false)], Result, [], _),
    Result == compatibility_not_ascertained.
test(step_8_compatible) :-
    fixture_purpose_answer(further_processing_compatible, Result, [], Citations),
    Result == purpose_compatible,
    Citations == [cite(eu_reg_2016_679_art_6_4)].
test(step_8_not_compatible) :-
    fixture_purpose_answer(further_processing_not_compatible, Result, [], Citations),
    Result == purpose_not_compatible,
    Citations == [cite(eu_reg_2016_679_art_6_4)].
test(step_9_an_absent_judgement_is_named_not_a_factor) :-
    purpose_answer([attribute(new_purpose_processing, true)], Result, [], []),
    Result == indeterminate([compatible_purpose]).
test(step_9_an_unsure_judgement_is_referred_with_two_pairs) :-
    fixture_purpose_answer(further_processing_compatibility_unsure, Result, [], []),
    Result == needs_legal_review(open_textured(compatible_purpose, cite(eu_reg_2016_679_art_6_4)), [inputs_relied_on([new_purpose_processing - true, compatible_purpose - unsure])]).
test(the_checklist_of_every_way_ruled_out_has_six_unmet_rows) :-
    gdpr_art6_lawful_basis_profile_for(every_way_ruled_out, Profile),
    gdpr_art6_lawful_basis_checklist(Profile, Items),
    Items == [item(way_a, unmet(way_fails), cite(eu_reg_2016_679_art_6_1_a)), item(way_b, unmet(way_fails), cite(eu_reg_2016_679_art_6_1_b)), item(way_c, unmet(way_fails), cite(eu_reg_2016_679_art_6_1_c)), item(way_d, unmet(way_fails), cite(eu_reg_2016_679_art_6_1_d)), item(way_e, unmet(way_fails), cite(eu_reg_2016_679_art_6_1_e)), item(way_f, unmet(way_fails), cite(eu_reg_2016_679_art_6_1_f))].
test(the_checklist_names_the_unresolved_keys_of_an_open_way) :-
    gdpr_art6_lawful_basis_checklist([attribute(basis_claimed, public_interest_task), attribute(public_interest_task_necessary, unsure)], Items),
    Items == [item(way_e, unknown([public_interest_task_necessary, public_interest_task_laid_down_by_law]), cite(eu_reg_2016_679_art_6_1_e))].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, point_a_holds_and_copies_the_consent_statement, point_b_holds, point_c_holds_with_its_law_and_cites_article_6_3, point_d_holds, point_e_holds_with_its_law_and_cites_article_6_3, point_f_holds_and_cites_the_last_subparagraph, point_f_holding_flags_the_child_then_the_special_category, every_way_that_holds_is_cited, a_way_that_holds_decides_whatever_is_unsure_or_absent, the_child_is_not_flagged_when_point_f_does_not_hold, a_special_category_is_flagged_on_any_eligible_answer, a_special_category_attested_false_is_not_flagged, point_a_fails_and_copies_the_false_statement, point_c_fails_on_its_law_and_cites_article_6_3, point_c_fails_on_necessity_without_article_6_3, point_e_fails_on_its_law, point_f_fails_for_a_public_authority_and_cites_the_last_subparagraph, point_f_fails_on_the_balance, every_way_ruled_out_cites_every_point, an_ineligible_answer_carries_no_flag, step_3a_the_empty_profile_names_contract_necessary, step_3a_a_missing_crisp_key_of_point_f_is_named, step_3b_a_one_step_statement_is_referred_before_a_missing_judgement, step_4_the_missing_judgement_of_a_two_key_way, step_4_a_missing_key_is_named_before_an_unsure_one, step_5_an_absent_law_statement_is_referred_before_an_unsure_judgement, step_5_the_legal_obligation_statement_is_referred, step_6_an_unsure_contract_necessity_is_referred, step_6_an_unsure_balance_carries_the_child, step_6_pairs_of_all_six_ways_in_root_order, step_6_the_first_unsure_judgement_in_root_order, a_duplicate_key_answers_with_input_problems, a_three_argument_attestation_answers_with_input_problems, step_7_no_new_purpose_does_not_engage_the_test, step_7_an_absent_new_purpose_is_named, step_7a_a_factor_left_out_cites_every_point_of_article_6_4, step_7a_does_not_read_an_absent_judgement, step_8_compatible, step_8_not_compatible, step_9_an_absent_judgement_is_named_not_a_factor, step_9_an_unsure_judgement_is_referred_with_two_pairs, the_checklist_of_every_way_ruled_out_has_six_unmet_rows, the_checklist_names_the_unresolved_keys_of_an_open_way]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
