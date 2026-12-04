% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_gdpr_art6_lawful_basis, [lawful_basis_status/4, purpose_compatibility/4, decide_gdpr_art6_lawful_basis/2, gdpr_art6_lawful_basis_status/2, gdpr_art6_lawful_basis_checklist/2, gdpr_art6_lawful_basis_decision_resolvable/1, gdpr_art6_lawful_basis_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_kernel, [gdpr_art6_lawful_basis_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_fixtures, [gdpr_art6_lawful_basis_subject/1, gdpr_art6_lawful_basis_profile_for/2, gdpr_art6_lawful_basis_assess/2]).

subject_value(Subject, Key, Value) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    member(attribute(Key, Value), Profile).

expect_lawful(Subject, ExpectedResult, ExpectedBasis, ExpectedCitations) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    findall(Found - FoundBasis - FoundCitations, lawful_basis_status(Profile, Found, FoundBasis, FoundCitations), Answers),
    Answers = [Result - Basis - Citations],
    Result == ExpectedResult,
    Basis == ExpectedBasis,
    sort(Citations, SortedCitations),
    sort(ExpectedCitations, SortedExpected),
    SortedCitations == SortedExpected.

expect_purpose(Subject, ExpectedResult, ExpectedCitations) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    findall(Found - FoundBasis - FoundCitations, purpose_compatibility(Profile, Found, FoundBasis, FoundCitations), Answers),
    Answers = [Result - Basis - Citations],
    Result == ExpectedResult,
    Basis == [],
    sort(Citations, SortedCitations),
    sort(ExpectedCitations, SortedExpected),
    SortedCitations == SortedExpected.

subject_status(Subject, Status) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    gdpr_art6_lawful_basis_status(Profile, Status).

subject_is_eligible(Subject) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    lawful_basis_status(Profile, eligible, _, _).

subject_is_ineligible(Subject) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    lawful_basis_status(Profile, ineligible, _, _).

one_answer_each(Subject) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    findall(Result, lawful_basis_status(Profile, Result, _, _), LawfulResults),
    length(LawfulResults, 1),
    findall(Result, purpose_compatibility(Profile, Result, _, _), PurposeResults),
    length(PurposeResults, 1),
    findall(Problems, gdpr_art6_lawful_basis_input_problems(Profile, Problems), ProblemLists),
    length(ProblemLists, 1).

resolves_with_checklist(Subject) :-
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    gdpr_art6_lawful_basis_decision_resolvable(Profile),
    gdpr_art6_lawful_basis_checklist(Profile, [_FirstItem|_OtherItems]),
    gdpr_art6_lawful_basis_assess(Subject, gdpr_art6_lawful_basis_verdict(Result, _Citations)),
    functor(Result, Status, _),
    gdpr_art6_lawful_basis_status_values(StatusValues),
    member(Status, StatusValues).

referral_context(Context) :-
    gdpr_art6_lawful_basis_profile_for(unsure_contract_necessity, Profile),
    lawful_basis_status(Profile, Result, Basis, Citations),
    Basis == [],
    Citations == [],
    Result = needs_legal_review(_, Context).

test(every_subject_is_registered_once_and_has_a_profile) :-
    findall(Subject, gdpr_art6_lawful_basis_subject(Subject), Subjects),
    sort(Subjects, Unique),
    length(Subjects, Count),
    length(Unique, Count),
    findall(Subject, (member(Subject, Subjects), gdpr_art6_lawful_basis_profile_for(Subject, _)), Profiled),
    Profiled == Subjects.
test(every_subject_has_exactly_one_answer_per_query) :-
    findall(Subject, gdpr_art6_lawful_basis_subject(Subject), Subjects),
    maplist(one_answer_each, Subjects).
test(every_subject_resolves_with_a_cited_checklist) :-
    findall(Subject, gdpr_art6_lawful_basis_subject(Subject), Subjects),
    maplist(resolves_with_checklist, Subjects).
test(the_baseline_fixture_is_eligible) :-
    expect_lawful(todo_baseline_subject, eligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)]).
test(consent_attested_true_is_eligible) :-
    subject_value(consent_claimed_attested_true, consent_given_and_conditions_met, Statement),
    expect_lawful(consent_claimed_attested_true, eligible, [outside_fact(consent_given_and_conditions_met, Statement)], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_a)]).
test(consent_attested_true_status_is_eligible) :-
    subject_status(consent_claimed_attested_true, eligible).
test(consent_attested_false_is_ineligible) :-
    subject_value(consent_claimed_attested_false, consent_given_and_conditions_met, Statement),
    expect_lawful(consent_claimed_attested_false, ineligible, [outside_fact(consent_given_and_conditions_met, Statement)], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_a)]).
test(a_url_evidence_is_copied_unchanged_into_basis) :-
    Statement = attested(true, attestation(controller_host, stated_on_2026_11_30, host_statement_reason, url('https://consent.example/records/17', retrieved_on_2026_11_30))),
    Profile = [attribute(basis_claimed, consent), attribute(consent_given_and_conditions_met, Statement)],
    gdpr_art6_lawful_basis_input_problems(Profile, []),
    findall(Result - Basis - Citations, lawful_basis_status(Profile, Result, Basis, Citations), Answers),
    Answers = [eligible - [outside_fact(consent_given_and_conditions_met, Copied)] - _],
    Copied == Statement.
test(a_url_evidence_holding_an_unbound_variable_is_wrong_type) :-
    gdpr_art6_lawful_basis_input_problems([attribute(consent_given_and_conditions_met, attested(true, attestation(controller_host, stated_on_2026_11_30, host_statement_reason, url(_, retrieved_on_2026_11_30))))], Problems),
    Problems == [wrong_type(consent_given_and_conditions_met)].
test(a_document_evidence_is_copied_unchanged_into_basis) :-
    Statement = attested(false, attestation(controller_host, stated_on_2026_11_30, host_statement_reason, document(upload_17, sha256_of_the_upload))),
    Profile = [attribute(basis_claimed, legal_obligation), attribute(legal_obligation_necessary, true), attribute(legal_obligation_laid_down_by_law, Statement)],
    gdpr_art6_lawful_basis_input_problems(Profile, []),
    findall(Result - Basis, lawful_basis_status(Profile, Result, Basis, _), Answers),
    Answers = [ineligible - [outside_fact(legal_obligation_laid_down_by_law, Copied)]],
    Copied == Statement.
test(a_document_evidence_holding_an_unbound_variable_is_wrong_type) :-
    gdpr_art6_lawful_basis_input_problems([attribute(special_category, attested(true, attestation(controller_host, stated_on_2026_11_30, host_statement_reason, document(upload_17, _))))], Problems),
    Problems == [wrong_type(special_category)].
test(contract_necessary_is_eligible) :-
    expect_lawful(contract_claimed_necessary, eligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)]).
test(contract_necessary_verdict_through_assess) :-
    gdpr_art6_lawful_basis_assess(contract_claimed_necessary, gdpr_art6_lawful_basis_verdict(eligible, _)).
test(contract_necessary_checklist_row_is_met) :-
    gdpr_art6_lawful_basis_profile_for(contract_claimed_necessary, Profile),
    gdpr_art6_lawful_basis_checklist(Profile, Items),
    Items == [item(way_b, met, cite(eu_reg_2016_679_art_6_1_b))].
test(contract_not_necessary_is_ineligible) :-
    expect_lawful(contract_claimed_not_necessary, ineligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)]).
test(contract_not_necessary_checklist_row_is_unmet) :-
    gdpr_art6_lawful_basis_profile_for(contract_claimed_not_necessary, Profile),
    gdpr_art6_lawful_basis_checklist(Profile, Items),
    Items == [item(way_b, unmet(way_fails), cite(eu_reg_2016_679_art_6_1_b))].
test(legal_obligation_with_law_is_eligible) :-
    subject_value(legal_obligation_claimed_with_law, legal_obligation_laid_down_by_law, Statement),
    expect_lawful(legal_obligation_claimed_with_law, eligible, [outside_fact(legal_obligation_laid_down_by_law, Statement)], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_c), cite(eu_reg_2016_679_art_6_3)]).
test(legal_obligation_without_law_is_ineligible) :-
    subject_value(legal_obligation_claimed_without_law, legal_obligation_laid_down_by_law, Statement),
    expect_lawful(legal_obligation_claimed_without_law, ineligible, [outside_fact(legal_obligation_laid_down_by_law, Statement)], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_c), cite(eu_reg_2016_679_art_6_3)]).
test(legal_obligation_not_necessary_is_ineligible_without_art_6_3) :-
    expect_lawful(legal_obligation_claimed_not_necessary, ineligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_c)]).
test(vital_interests_necessary_is_eligible) :-
    expect_lawful(vital_interests_claimed_necessary, eligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_d)]).
test(vital_interests_not_necessary_is_ineligible) :-
    expect_lawful(vital_interests_claimed_not_necessary, ineligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_d)]).
test(public_interest_task_with_law_is_eligible) :-
    subject_value(public_interest_task_claimed_with_law, public_interest_task_laid_down_by_law, Statement),
    expect_lawful(public_interest_task_claimed_with_law, eligible, [outside_fact(public_interest_task_laid_down_by_law, Statement)], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_e), cite(eu_reg_2016_679_art_6_3)]).
test(public_interest_task_without_law_is_ineligible) :-
    subject_value(public_interest_task_claimed_without_law, public_interest_task_laid_down_by_law, Statement),
    expect_lawful(public_interest_task_claimed_without_law, ineligible, [outside_fact(public_interest_task_laid_down_by_law, Statement)], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_e), cite(eu_reg_2016_679_art_6_3)]).
test(legitimate_interests_not_overridden_is_eligible) :-
    expect_lawful(legitimate_interests_claimed_not_overridden, eligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_f), cite(eu_reg_2016_679_art_6_1_second_subpara)]).
test(legitimate_interests_by_public_authority_is_ineligible) :-
    expect_lawful(legitimate_interests_claimed_public_authority, ineligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_f), cite(eu_reg_2016_679_art_6_1_second_subpara)]).
test(legitimate_interests_overridden_is_ineligible) :-
    expect_lawful(legitimate_interests_claimed_overridden, ineligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_f)]).
test(the_child_and_special_category_are_flagged_only) :-
    subject_value(legitimate_interests_with_child_and_special_category, child_data_subject, ChildStatement),
    subject_value(legitimate_interests_with_child_and_special_category, special_category, SpecialStatement),
    expect_lawful(legitimate_interests_with_child_and_special_category, eligible, [flagged(child_data_subject, ChildStatement), flagged(special_category, SpecialStatement)], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_f), cite(eu_reg_2016_679_art_6_1_second_subpara)]).
test(the_flagged_subject_checklist_has_six_rows) :-
    gdpr_art6_lawful_basis_profile_for(legitimate_interests_with_child_and_special_category, Profile),
    gdpr_art6_lawful_basis_checklist(Profile, Items),
    length(Items, 6),
    member(item(way_f, met, cite(eu_reg_2016_679_art_6_1_f)), Items).
test(every_way_ruled_out_is_ineligible) :-
    subject_value(every_way_ruled_out, consent_given_and_conditions_met, Statement),
    expect_lawful(every_way_ruled_out, ineligible, [outside_fact(consent_given_and_conditions_met, Statement)], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_a), cite(eu_reg_2016_679_art_6_1_b), cite(eu_reg_2016_679_art_6_1_c), cite(eu_reg_2016_679_art_6_1_d), cite(eu_reg_2016_679_art_6_1_e), cite(eu_reg_2016_679_art_6_1_f)]).
test(one_way_left_is_eligible) :-
    expect_lawful(every_way_ruled_out_but_contract, eligible, [], [cite(eu_reg_2016_679_art_6_1), cite(eu_reg_2016_679_art_6_1_b)]).
test(the_empty_profile_names_contract_necessary) :-
    expect_lawful(empty_profile, indeterminate([contract_necessary]), [], []).
test(the_empty_profile_status_is_indeterminate) :-
    subject_status(empty_profile, indeterminate).
test(a_one_step_statement_is_referred_before_a_missing_judgement) :-
    expect_lawful(one_step_statement_before_missing_judgement, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_6_1_a), cite(consent_basis_statement)), [resolution(cite(consent_basis_statement), not_attempted), inputs_relied_on([consent_given_and_conditions_met - absent])]), [], []).
test(the_judgement_of_a_two_key_way_is_named) :-
    expect_lawful(missing_judgement_of_two_key_way, indeterminate([legal_obligation_necessary]), [], []).
test(an_absent_law_statement_is_referred_before_an_unsure_judgement) :-
    expect_lawful(absent_law_statement_before_unsure_judgement, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_6_3), cite(public_interest_task_law_statement)), [resolution(cite(public_interest_task_law_statement), not_attempted), inputs_relied_on([public_interest_task_laid_down_by_law - absent])]), [], []).
test(an_unsure_contract_necessity_is_referred) :-
    expect_lawful(unsure_contract_necessity, needs_legal_review(open_textured(contract_necessary, cite(eu_reg_2016_679_art_6_1_b)), [inputs_relied_on([basis_claimed - contract, contract_necessary - unsure])]), [], []).
test(an_unsure_contract_necessity_status_is_a_referral) :-
    subject_status(unsure_contract_necessity, needs_legal_review).
test(an_unsure_balance_carries_the_child_in_its_pairs) :-
    subject_value(unsure_balance_with_child, child_data_subject, ChildStatement),
    expect_lawful(unsure_balance_with_child, needs_legal_review(open_textured(interests_overridden, cite(eu_reg_2016_679_art_6_1_f)), [inputs_relied_on([basis_claimed - legitimate_interests, processing_by_public_authority_in_its_tasks - false, legitimate_interests_pursued - true, interests_overridden - unsure, child_data_subject - ChildStatement])]), [], []).
test(an_appended_provenance_item_leaves_the_scored_context) :-
    referral_context(Context),
    append(Context, [provenance(step_6, [cite(eu_reg_2016_679_art_6_1_b)])], Extended),
    select(provenance(Clause, Citations), Extended, Scored),
    Clause == step_6,
    Citations == [cite(eu_reg_2016_679_art_6_1_b)],
    Scored == Context.
test(the_referral_context_is_its_relied_inputs) :-
    referral_context(Context),
    Context == [inputs_relied_on([basis_claimed - contract, contract_necessary - unsure])].
test(an_unknown_key_is_an_input_problem_for_both_queries) :-
    expect_lawful(unknown_key_profile, input_problems([unknown_key(colour)]), [], []),
    expect_purpose(unknown_key_profile, input_problems([unknown_key(colour)]), []).
test(a_duplicate_key_is_named_once) :-
    gdpr_art6_lawful_basis_profile_for(duplicate_key_profile, Profile),
    gdpr_art6_lawful_basis_input_problems(Profile, Problems),
    Problems == [duplicate_key(contract_necessary)],
    expect_lawful(duplicate_key_profile, input_problems([duplicate_key(contract_necessary)]), [], []).
test(a_three_argument_attestation_is_wrong_type) :-
    expect_lawful(three_argument_attestation, input_problems([wrong_type(consent_given_and_conditions_met)]), [], []).
test(a_three_argument_attestation_status_is_input_problems) :-
    subject_status(three_argument_attestation, input_problems).
test(a_four_argument_attestation_has_no_problem) :-
    gdpr_art6_lawful_basis_profile_for(consent_claimed_attested_true, Profile),
    gdpr_art6_lawful_basis_input_problems(Profile, Problems),
    Problems == [].
test(an_input_problem_checklist_has_its_one_row) :-
    gdpr_art6_lawful_basis_profile_for(unknown_key_profile, Profile),
    gdpr_art6_lawful_basis_checklist(Profile, Items),
    Items == [item(input_check, unmet(input_problems([unknown_key(colour)])), cite(eu_reg_2016_679_art_6_1))].
test(no_new_purpose_does_not_engage_the_test) :-
    expect_purpose(further_processing_not_new_purpose, compatibility_test_not_engaged, [cite(eu_reg_2016_679_art_6_4)]).
test(an_absent_new_purpose_is_named) :-
    expect_purpose(empty_profile, indeterminate([new_purpose_processing]), []).
test(a_compatible_new_purpose_is_compatible) :-
    expect_purpose(further_processing_compatible, purpose_compatible, [cite(eu_reg_2016_679_art_6_4)]).
test(an_incompatible_new_purpose_is_not_compatible) :-
    expect_purpose(further_processing_not_compatible, purpose_not_compatible, [cite(eu_reg_2016_679_art_6_4)]).
test(a_factor_left_out_is_not_ascertained) :-
    expect_purpose(further_processing_factor_left_out, compatibility_not_ascertained, [cite(eu_reg_2016_679_art_6_4), cite(eu_reg_2016_679_art_6_4_a), cite(eu_reg_2016_679_art_6_4_b), cite(eu_reg_2016_679_art_6_4_c), cite(eu_reg_2016_679_art_6_4_d), cite(eu_reg_2016_679_art_6_4_e)]).
test(an_unsure_compatibility_is_referred_with_two_pairs) :-
    expect_purpose(further_processing_compatibility_unsure, needs_legal_review(open_textured(compatible_purpose, cite(eu_reg_2016_679_art_6_4)), [inputs_relied_on([new_purpose_processing - true, compatible_purpose - unsure])]), []).
test(the_art_6_4_keys_do_not_decide_the_lawful_basis) :-
    expect_lawful(further_processing_compatible, indeterminate([contract_necessary]), [], []).

test(consent_attested_false_is_not_eligible, fail) :-
    subject_is_eligible(consent_claimed_attested_false).
test(consent_attested_true_is_not_ineligible, fail) :-
    subject_is_ineligible(consent_claimed_attested_true).
test(a_url_evidence_attested_true_is_not_ineligible, fail) :-
    lawful_basis_status([attribute(basis_claimed, consent), attribute(consent_given_and_conditions_met, attested(true, attestation(controller_host, stated_on_2026_11_30, host_statement_reason, url('https://consent.example/records/17', retrieved_on_2026_11_30))))], ineligible, _, _).
test(a_document_evidence_attested_false_is_not_eligible, fail) :-
    lawful_basis_status([attribute(basis_claimed, legal_obligation), attribute(legal_obligation_necessary, true), attribute(legal_obligation_laid_down_by_law, attested(false, attestation(controller_host, stated_on_2026_11_30, host_statement_reason, document(upload_17, sha256_of_the_upload))))], eligible, _, _).
test(contract_not_necessary_is_not_eligible, fail) :-
    subject_is_eligible(contract_claimed_not_necessary).
test(legal_obligation_without_law_is_not_eligible, fail) :-
    subject_is_eligible(legal_obligation_claimed_without_law).
test(legal_obligation_not_necessary_is_not_eligible, fail) :-
    subject_is_eligible(legal_obligation_claimed_not_necessary).
test(vital_interests_not_necessary_is_not_eligible, fail) :-
    subject_is_eligible(vital_interests_claimed_not_necessary).
test(public_interest_task_without_law_is_not_eligible, fail) :-
    subject_is_eligible(public_interest_task_claimed_without_law).
test(legitimate_interests_by_public_authority_is_not_eligible, fail) :-
    subject_is_eligible(legitimate_interests_claimed_public_authority).
test(legitimate_interests_overridden_is_not_eligible, fail) :-
    subject_is_eligible(legitimate_interests_claimed_overridden).
test(every_way_ruled_out_is_not_eligible, fail) :-
    subject_is_eligible(every_way_ruled_out).
test(one_way_left_is_not_ineligible, fail) :-
    subject_is_ineligible(every_way_ruled_out_but_contract).
test(the_empty_profile_is_not_eligible, fail) :-
    subject_is_eligible(empty_profile).
test(a_one_step_statement_does_not_name_the_judgement_behind_it, fail) :-
    gdpr_art6_lawful_basis_profile_for(one_step_statement_before_missing_judgement, Profile),
    lawful_basis_status(Profile, indeterminate(_), _, _).
test(the_judgement_of_a_two_key_way_is_not_referred, fail) :-
    gdpr_art6_lawful_basis_profile_for(missing_judgement_of_two_key_way, Profile),
    lawful_basis_status(Profile, needs_legal_review(_, _), _, _).
test(an_unsure_balance_is_not_eligible, fail) :-
    subject_is_eligible(unsure_balance_with_child).
test(the_referral_context_carries_no_provenance_item, fail) :-
    referral_context(Context),
    member(provenance(_, _), Context).
test(an_unknown_key_profile_is_not_eligible, fail) :-
    subject_is_eligible(unknown_key_profile).
test(a_compatible_new_purpose_is_not_incompatible, fail) :-
    gdpr_art6_lawful_basis_profile_for(further_processing_compatible, Profile),
    purpose_compatibility(Profile, purpose_not_compatible, _, _).
test(an_incompatible_new_purpose_is_not_compatible_answer, fail) :-
    gdpr_art6_lawful_basis_profile_for(further_processing_not_compatible, Profile),
    purpose_compatibility(Profile, purpose_compatible, _, _).
test(a_factor_left_out_is_not_compatible, fail) :-
    gdpr_art6_lawful_basis_profile_for(further_processing_factor_left_out, Profile),
    purpose_compatibility(Profile, purpose_compatible, _, _).

cp_test_names([every_subject_is_registered_once_and_has_a_profile, every_subject_has_exactly_one_answer_per_query, every_subject_resolves_with_a_cited_checklist, the_baseline_fixture_is_eligible, consent_attested_true_is_eligible, consent_attested_true_status_is_eligible, consent_attested_false_is_ineligible, a_url_evidence_is_copied_unchanged_into_basis, a_url_evidence_holding_an_unbound_variable_is_wrong_type, a_document_evidence_is_copied_unchanged_into_basis, a_document_evidence_holding_an_unbound_variable_is_wrong_type, contract_necessary_is_eligible, contract_necessary_verdict_through_assess, contract_necessary_checklist_row_is_met, contract_not_necessary_is_ineligible, contract_not_necessary_checklist_row_is_unmet, legal_obligation_with_law_is_eligible, legal_obligation_without_law_is_ineligible, legal_obligation_not_necessary_is_ineligible_without_art_6_3, vital_interests_necessary_is_eligible, vital_interests_not_necessary_is_ineligible, public_interest_task_with_law_is_eligible, public_interest_task_without_law_is_ineligible, legitimate_interests_not_overridden_is_eligible, legitimate_interests_by_public_authority_is_ineligible, legitimate_interests_overridden_is_ineligible, the_child_and_special_category_are_flagged_only, the_flagged_subject_checklist_has_six_rows, every_way_ruled_out_is_ineligible, one_way_left_is_eligible, the_empty_profile_names_contract_necessary, the_empty_profile_status_is_indeterminate, a_one_step_statement_is_referred_before_a_missing_judgement, the_judgement_of_a_two_key_way_is_named, an_absent_law_statement_is_referred_before_an_unsure_judgement, an_unsure_contract_necessity_is_referred, an_unsure_contract_necessity_status_is_a_referral, an_unsure_balance_carries_the_child_in_its_pairs, an_appended_provenance_item_leaves_the_scored_context, the_referral_context_is_its_relied_inputs, an_unknown_key_is_an_input_problem_for_both_queries, a_duplicate_key_is_named_once, a_three_argument_attestation_is_wrong_type, a_three_argument_attestation_status_is_input_problems, a_four_argument_attestation_has_no_problem, an_input_problem_checklist_has_its_one_row, no_new_purpose_does_not_engage_the_test, an_absent_new_purpose_is_named, a_compatible_new_purpose_is_compatible, an_incompatible_new_purpose_is_not_compatible, a_factor_left_out_is_not_ascertained, an_unsure_compatibility_is_referred_with_two_pairs, the_art_6_4_keys_do_not_decide_the_lawful_basis]).
cp_test_fail_names([consent_attested_false_is_not_eligible, consent_attested_true_is_not_ineligible, a_url_evidence_attested_true_is_not_ineligible, a_document_evidence_attested_false_is_not_eligible, contract_not_necessary_is_not_eligible, legal_obligation_without_law_is_not_eligible, legal_obligation_not_necessary_is_not_eligible, vital_interests_not_necessary_is_not_eligible, public_interest_task_without_law_is_not_eligible, legitimate_interests_by_public_authority_is_not_eligible, legitimate_interests_overridden_is_not_eligible, every_way_ruled_out_is_not_eligible, one_way_left_is_not_ineligible, the_empty_profile_is_not_eligible, a_one_step_statement_does_not_name_the_judgement_behind_it, the_judgement_of_a_two_key_way_is_not_referred, an_unsure_balance_is_not_eligible, the_referral_context_carries_no_provenance_item, an_unknown_key_profile_is_not_eligible, a_compatible_new_purpose_is_not_incompatible, an_incompatible_new_purpose_is_not_compatible_answer, a_factor_left_out_is_not_compatible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
