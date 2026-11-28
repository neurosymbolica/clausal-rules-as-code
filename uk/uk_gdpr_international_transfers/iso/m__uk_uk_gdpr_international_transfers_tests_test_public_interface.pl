% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_uk_gdpr_international_transfers, [uk_appropriate_safeguards/3, uk_transfer_condition/3, uk_transfer_permitted/3, uk_approval_regulations_power/3, decide_uk_gdpr_international_transfers/2, uk_gdpr_international_transfers_status/2, uk_gdpr_international_transfers_checklist/2, uk_gdpr_international_transfers_decision_resolvable/1, uk_gdpr_international_transfers_status_values/1]).
:- use_module(m__uk_uk_gdpr_international_transfers_kernel, [uk_gdpr_international_transfers_input_problems/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_fixtures, [uk_gdpr_international_transfers_subject/1, uk_gdpr_international_transfers_profile_for/2, uk_gdpr_international_transfers_assess/2]).

expected_status(approved_and_compliant, transfer_permitted).
expected_status(approved_but_not_compliant, transfer_not_permitted).
expected_status(binding_corporate_rules_route, transfer_permitted).
expected_status(binding_corporate_rules_route_restricted, transfer_not_permitted).
expected_status(commission_clauses_in_force, transfer_permitted).
expected_status(commission_clauses_treated_as_not_issued, transfer_not_permitted).
expected_status(public_body_case_b, transfer_permitted).
expected_status(public_body_parties_not_satisfied, transfer_not_permitted).
expected_status(derogation_route, transfer_permitted).
expected_status(derogation_not_relied_on, transfer_not_permitted).
expected_status(compliance_unsure_after_approval, needs_legal_review(open_textured(transfer_complies_with_other_provisions, cite(uk_gdpr_art_44a_1_b)), [inputs_relied_on([transfer_approved_by_regulations_in_force - true, transfer_complies_with_other_provisions - unsure])])).
expected_status(approval_unknown, indeterminate([transfer_approved_by_regulations_in_force])).
expected_status(unknown_key_profile, input_problems([unknown_key(colour)])).
expected_status(duplicate_and_wrong_type, input_problems([duplicate_key(safeguard_mechanism), wrong_type(transfer_breaches_article_49a_restriction), unknown_key(colour)])).

near_miss_pair(approved_and_compliant, approved_but_not_compliant).
near_miss_pair(binding_corporate_rules_route, binding_corporate_rules_route_restricted).
near_miss_pair(commission_clauses_in_force, commission_clauses_treated_as_not_issued).
near_miss_pair(public_body_case_b, public_body_parties_not_satisfied).
near_miss_pair(derogation_route, derogation_not_relied_on).

test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject - Status, (uk_gdpr_international_transfers_subject(Subject), uk_gdpr_international_transfers_assess(Subject, uk_gdpr_international_transfers_verdict(Status, _Citations))), Actual),
    findall(Subject - Status, expected_status(Subject, Status), Expected),
    clausal_msort(Actual, ActualSorted),
    clausal_msort(Expected, ExpectedSorted),
    ActualSorted == ExpectedSorted.
test(every_subject_has_a_four_item_checklist) :-
    findall(Subject - Length, (uk_gdpr_international_transfers_subject(Subject), uk_gdpr_international_transfers_profile_for(Subject, Profile), uk_gdpr_international_transfers_checklist(Profile, Checklist), length(Checklist, Length)), Lengths),
    findall(Subject - 4, uk_gdpr_international_transfers_subject(Subject), Expected),
    clausal_msort(Lengths, LengthsSorted),
    clausal_msort(Expected, ExpectedSorted),
    LengthsSorted == ExpectedSorted.
test(every_final_status_is_in_the_status_vocabulary) :-
    uk_gdpr_international_transfers_status_values(StatusValues),
    findall(Status, (near_miss_pair(Positive, Negative), member(Subject, [Positive, Negative]), uk_gdpr_international_transfers_assess(Subject, uk_gdpr_international_transfers_verdict(Status, _Citations))), Statuses),
    sort(Statuses, Distinct),
    clausal_msort(StatusValues, ValuesSorted),
    Distinct == ValuesSorted.
test(every_near_miss_control_gets_the_opposite_verdict) :-
    findall(PositiveStatus - NegativeStatus, (near_miss_pair(Positive, Negative), uk_gdpr_international_transfers_assess(Positive, uk_gdpr_international_transfers_verdict(PositiveStatus, _PositiveCitations)), uk_gdpr_international_transfers_assess(Negative, uk_gdpr_international_transfers_verdict(NegativeStatus, _NegativeCitations))), Pairs),
    sort(Pairs, Distinct),
    Distinct == [transfer_permitted - transfer_not_permitted].
test(safeguards_query_subject) :-
    findall(Result - Citations, uk_appropriate_safeguards([attribute(safeguard_mechanism, binding_corporate_rules), attribute(controller_or_processor_considers_test_met, true)], Result, Citations), [subject_to_appropriate_safeguards - Citations]),
    length(Citations, 32),
    member(cite(uk_dpa_2018_s_119a_7_a), Citations).
test(safeguards_query_not_subject) :-
    findall(Result, uk_appropriate_safeguards([attribute(safeguard_mechanism, no_safeguards)], Result, _), [not_subject_to_appropriate_safeguards]).
test(safeguards_query_withdrawn_document_is_not_subject) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, commission_standard_clauses), attribute(commission_clauses_document_status, not_in_force_at_transfer), attribute(controller_or_processor_considers_test_met, true)], not_subject_to_appropriate_safeguards, [_|_]).
test(safeguards_query_case_b) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, public_body_instrument), attribute(controller_or_processor_considers_test_met, false), attribute(public_body_parties_consider_test_met, true)], subject_to_appropriate_safeguards, _).
test(safeguards_query_indeterminate) :-
    uk_appropriate_safeguards([attribute(controller_or_processor_considers_test_met, true), attribute(public_body_parties_consider_test_met, true), attribute(commission_clauses_document_status, in_force_at_transfer)], indeterminate([safeguard_mechanism]), []).
test(safeguards_query_referral) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, public_body_instrument), attribute(controller_or_processor_considers_test_met, false), attribute(public_body_parties_consider_test_met, unsure)], needs_legal_review(open_textured(public_body_parties_consider_test_met, cite(uk_gdpr_art_46_1a_b_ii)), [inputs_relied_on([safeguard_mechanism - public_body_instrument, controller_or_processor_considers_test_met - false, public_body_parties_consider_test_met - unsure])]), []).
test(safeguards_query_input_problems) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, maybe)], input_problems([wrong_type(safeguard_mechanism)]), []).
test(condition_query_by_approval) :-
    findall(Result - Citations, uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_breaches_article_49a_restriction, true)], Result, Citations), [condition_met_by_approval_regulations - Citations]),
    length(Citations, 15).
test(condition_query_by_safeguards) :-
    uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, false), attribute(safeguard_mechanism, binding_corporate_rules), attribute(controller_or_processor_considers_test_met, true), attribute(transfer_breaches_article_49a_restriction, false)], condition_met_by_appropriate_safeguards, Citations),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(uk_gdpr_art_44a_2), cite(uk_gdpr_art_44a_2_b), cite(uk_gdpr_art_44a_3)].
test(condition_query_by_derogation) :-
    uk_gdpr_international_transfers_profile_for(derogation_route, Profile),
    uk_transfer_condition(Profile, condition_met_by_derogation, Citations),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(uk_gdpr_art_44a_2), cite(uk_gdpr_art_44a_2_c), cite(uk_gdpr_art_44a_3)].
test(condition_query_not_met) :-
    uk_gdpr_international_transfers_profile_for(derogation_not_relied_on, Profile),
    uk_transfer_condition(Profile, condition_not_met, Citations),
    length(Citations, 5).
test(condition_query_restriction_settles_not_met) :-
    uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, false), attribute(transfer_breaches_article_49a_restriction, true)], condition_not_met, _).
test(condition_query_indeterminate_names_approval) :-
    uk_transfer_condition([attribute(safeguard_mechanism, binding_corporate_rules), attribute(controller_or_processor_considers_test_met, true), attribute(derogation_for_specific_situation_relied_on, false), attribute(transfer_breaches_article_49a_restriction, false)], indeterminate([transfer_approved_by_regulations_in_force]), []).
test(permitted_query_permitted) :-
    findall(Result - Citations, uk_transfer_permitted([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_complies_with_other_provisions, true)], Result, Citations), [transfer_permitted - Citations]),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(uk_gdpr_art_44a_1), cite(uk_gdpr_art_44a_1_a), cite(uk_gdpr_art_44a_1_b)].
test(permitted_query_not_permitted) :-
    uk_transfer_permitted([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_complies_with_other_provisions, false)], transfer_not_permitted, [_|_]).
test(permitted_query_indeterminate) :-
    uk_gdpr_international_transfers_profile_for(approval_unknown, Profile),
    uk_transfer_permitted(Profile, indeterminate([transfer_approved_by_regulations_in_force]), []).
test(permitted_query_referral) :-
    uk_transfer_permitted([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_complies_with_other_provisions, unsure)], needs_legal_review(open_textured(transfer_complies_with_other_provisions, cite(uk_gdpr_art_44a_1_b)), [inputs_relied_on([transfer_approved_by_regulations_in_force - true, transfer_complies_with_other_provisions - unsure])]), []).
test(power_query_may_be_made) :-
    findall(Result - Citations, uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, true)], Result, Citations), [approval_regulations_may_be_made - Citations]),
    length(Citations, 22).
test(power_query_may_not_be_made) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, false)], approval_regulations_may_not_be_made, Citations),
    length(Citations, 19).
test(power_query_indeterminate) :-
    uk_approval_regulations_power([], indeterminate([secretary_of_state_considers_test_met]), []).
test(power_query_referral) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, unsure)], needs_legal_review(open_textured(secretary_of_state_considers_test_met, cite(uk_gdpr_art_45a_2)), [inputs_relied_on([secretary_of_state_considers_test_met - unsure])]), []).
test(power_query_reads_only_its_own_key) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, true), attribute(transfer_complies_with_other_provisions, false)], approval_regulations_may_be_made, _).
test(referral_context_is_inputs_relied_on_alone) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, unsure)], needs_legal_review(_, Context), []),
    Context = [inputs_relied_on(_)].
test(input_check_well_formed_profile) :-
    uk_gdpr_international_transfers_input_problems([attribute(safeguard_mechanism, no_safeguards)], []).
test(input_check_reports_in_order) :-
    uk_gdpr_international_transfers_profile_for(duplicate_and_wrong_type, Profile),
    uk_gdpr_international_transfers_input_problems(Profile, [duplicate_key(safeguard_mechanism), wrong_type(transfer_breaches_article_49a_restriction), unknown_key(colour)]).
test(approved_and_compliant_is_permitted) :-
    uk_gdpr_international_transfers_assess(approved_and_compliant, uk_gdpr_international_transfers_verdict(transfer_permitted, Citations)),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(uk_gdpr_art_44a_1), cite(uk_gdpr_art_44a_1_a), cite(uk_gdpr_art_44a_1_b)].
test(approved_but_not_compliant_is_not_permitted) :-
    uk_gdpr_international_transfers_assess(approved_but_not_compliant, uk_gdpr_international_transfers_verdict(transfer_not_permitted, _)).
test(approved_and_compliant_checklist) :-
    uk_gdpr_international_transfers_profile_for(approved_and_compliant, Profile),
    uk_gdpr_international_transfers_checklist(Profile, [item(appropriate_safeguards, indeterminate([safeguard_mechanism]), []), item(transfer_condition, condition_met_by_approval_regulations, ConditionCitations), item(transfer_permitted, transfer_permitted, [_|_]), item(approval_regulations_power, approval_regulations_may_be_made, PowerCitations)]),
    member(cite(uk_gdpr_art_44a_2_a), ConditionCitations),
    member(cite(uk_gdpr_art_45a_1), PowerCitations).
test(approved_but_not_compliant_checklist) :-
    uk_gdpr_international_transfers_profile_for(approved_but_not_compliant, Profile),
    uk_gdpr_international_transfers_checklist(Profile, [item(appropriate_safeguards, indeterminate([safeguard_mechanism]), []), item(transfer_condition, condition_met_by_approval_regulations, _), item(transfer_permitted, transfer_not_permitted, [_|_]), item(approval_regulations_power, approval_regulations_may_not_be_made, PowerCitations)]),
    member(cite(uk_gdpr_art_45a_2), PowerCitations).
test(binding_corporate_rules_route_is_permitted) :-
    uk_gdpr_international_transfers_assess(binding_corporate_rules_route, uk_gdpr_international_transfers_verdict(transfer_permitted, _)).
test(binding_corporate_rules_route_checklist) :-
    uk_gdpr_international_transfers_profile_for(binding_corporate_rules_route, Profile),
    uk_gdpr_international_transfers_checklist(Profile, [item(appropriate_safeguards, subject_to_appropriate_safeguards, SafeguardsCitations), item(transfer_condition, condition_met_by_appropriate_safeguards, ConditionCitations), item(transfer_permitted, transfer_permitted, _), item(approval_regulations_power, needs_legal_review(open_textured(secretary_of_state_considers_test_met, cite(uk_gdpr_art_45a_2)), [inputs_relied_on([secretary_of_state_considers_test_met - unsure])]), [])]),
    length(SafeguardsCitations, 32),
    clausal_msort(ConditionCitations, ConditionSorted),
    ConditionSorted == [cite(uk_gdpr_art_44a_2), cite(uk_gdpr_art_44a_2_b), cite(uk_gdpr_art_44a_3)].
test(restricted_binding_corporate_rules_is_not_permitted) :-
    uk_gdpr_international_transfers_assess(binding_corporate_rules_route_restricted, uk_gdpr_international_transfers_verdict(transfer_not_permitted, _)).
test(restriction_defeats_point_b_but_not_the_safeguards) :-
    uk_gdpr_international_transfers_profile_for(binding_corporate_rules_route_restricted, Profile),
    uk_gdpr_international_transfers_checklist(Profile, Checklist),
    member(item(appropriate_safeguards, subject_to_appropriate_safeguards, _), Checklist),
    member(item(transfer_condition, condition_not_met, _), Checklist).
test(commission_clauses_in_force_is_permitted) :-
    uk_gdpr_international_transfers_assess(commission_clauses_in_force, uk_gdpr_international_transfers_verdict(transfer_permitted, _)).
test(commission_clauses_in_force_are_safeguards) :-
    uk_gdpr_international_transfers_profile_for(commission_clauses_in_force, Profile),
    uk_gdpr_international_transfers_checklist(Profile, Checklist),
    member(item(appropriate_safeguards, subject_to_appropriate_safeguards, SafeguardsCitations), Checklist),
    member(cite(uk_dpa_2018_s_119a_6), SafeguardsCitations).
test(commission_clauses_treated_as_not_issued_is_not_permitted) :-
    uk_gdpr_international_transfers_assess(commission_clauses_treated_as_not_issued, uk_gdpr_international_transfers_verdict(transfer_not_permitted, _)).
test(commission_clauses_treated_as_not_issued_are_not_safeguards) :-
    uk_gdpr_international_transfers_profile_for(commission_clauses_treated_as_not_issued, Profile),
    uk_gdpr_international_transfers_checklist(Profile, Checklist),
    member(item(appropriate_safeguards, not_subject_to_appropriate_safeguards, _), Checklist),
    member(item(transfer_condition, condition_not_met, _), Checklist).
test(public_body_case_b_is_permitted) :-
    uk_gdpr_international_transfers_assess(public_body_case_b, uk_gdpr_international_transfers_verdict(transfer_permitted, _)).
test(public_body_case_b_is_subject_to_safeguards) :-
    uk_gdpr_international_transfers_profile_for(public_body_case_b, Profile),
    uk_gdpr_international_transfers_checklist(Profile, Checklist),
    member(item(appropriate_safeguards, subject_to_appropriate_safeguards, _), Checklist),
    member(item(transfer_condition, condition_met_by_appropriate_safeguards, _), Checklist).
test(public_body_parties_not_satisfied_is_not_permitted) :-
    uk_gdpr_international_transfers_assess(public_body_parties_not_satisfied, uk_gdpr_international_transfers_verdict(transfer_not_permitted, _)).
test(derogation_route_is_permitted) :-
    uk_gdpr_international_transfers_assess(derogation_route, uk_gdpr_international_transfers_verdict(transfer_permitted, _)).
test(derogation_route_meets_the_condition_by_derogation) :-
    uk_gdpr_international_transfers_profile_for(derogation_route, Profile),
    uk_gdpr_international_transfers_checklist(Profile, Checklist),
    member(item(appropriate_safeguards, not_subject_to_appropriate_safeguards, _), Checklist),
    member(item(transfer_condition, condition_met_by_derogation, ConditionCitations), Checklist),
    member(cite(uk_gdpr_art_44a_2_c), ConditionCitations).
test(derogation_not_relied_on_is_not_permitted) :-
    uk_gdpr_international_transfers_assess(derogation_not_relied_on, uk_gdpr_international_transfers_verdict(transfer_not_permitted, _)).
test(compliance_unsure_goes_to_a_lawyer) :-
    uk_gdpr_international_transfers_profile_for(compliance_unsure_after_approval, Profile),
    decide_uk_gdpr_international_transfers(Profile, uk_gdpr_international_transfers_verdict(needs_legal_review(open_textured(transfer_complies_with_other_provisions, cite(uk_gdpr_art_44a_1_b)), [inputs_relied_on([transfer_approved_by_regulations_in_force - true, transfer_complies_with_other_provisions - unsure])]), [])).
test(approval_unknown_names_the_approval_key) :-
    uk_gdpr_international_transfers_profile_for(approval_unknown, Profile),
    uk_gdpr_international_transfers_status(Profile, indeterminate([transfer_approved_by_regulations_in_force])).
test(approval_unknown_checklist) :-
    uk_gdpr_international_transfers_profile_for(approval_unknown, Profile),
    uk_gdpr_international_transfers_checklist(Profile, [item(appropriate_safeguards, not_subject_to_appropriate_safeguards, [_|_]), item(transfer_condition, indeterminate([transfer_approved_by_regulations_in_force]), []), item(transfer_permitted, indeterminate([transfer_approved_by_regulations_in_force]), []), item(approval_regulations_power, indeterminate([secretary_of_state_considers_test_met]), [])]).
test(unknown_key_is_an_input_problem) :-
    uk_gdpr_international_transfers_assess(unknown_key_profile, uk_gdpr_international_transfers_verdict(input_problems([unknown_key(colour)]), [])).
test(duplicate_and_wrong_type_are_reported_in_order) :-
    uk_gdpr_international_transfers_assess(duplicate_and_wrong_type, uk_gdpr_international_transfers_verdict(input_problems([duplicate_key(safeguard_mechanism), wrong_type(transfer_breaches_article_49a_restriction), unknown_key(colour)]), [])).
test(input_problems_reach_every_checklist_item) :-
    uk_gdpr_international_transfers_profile_for(unknown_key_profile, Profile),
    uk_gdpr_international_transfers_checklist(Profile, Checklist),
    findall(Result, member(item(_, Result, []), Checklist), Results),
    sort(Results, Distinct),
    Distinct == [input_problems([unknown_key(colour)])].
test(not_a_list_is_wrong_type_profile) :-
    uk_gdpr_international_transfers_status(not_a_profile, input_problems([wrong_type(profile)])).
test(baseline_profile_resolves) :-
    uk_gdpr_international_transfers_profile_for(todo_baseline_subject, Profile),
    uk_gdpr_international_transfers_decision_resolvable(Profile),
    uk_gdpr_international_transfers_checklist(Profile, [_|_]),
    findall(Status, uk_gdpr_international_transfers_status(Profile, Status), [transfer_permitted]).
test(status_yields_exactly_one_solution) :-
    uk_gdpr_international_transfers_profile_for(binding_corporate_rules_route, Profile),
    findall(Status, uk_gdpr_international_transfers_status(Profile, Status), Statuses),
    Statuses == [transfer_permitted].

test(safeguards_query_subject_is_not_refused, fail) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, binding_corporate_rules), attribute(controller_or_processor_considers_test_met, true)], not_subject_to_appropriate_safeguards, _).
test(condition_query_not_met_is_not_met_by_derogation, fail) :-
    uk_gdpr_international_transfers_profile_for(derogation_not_relied_on, Profile),
    uk_transfer_condition(Profile, condition_met_by_derogation, _).
test(permitted_query_not_permitted_is_not_permitted_positively, fail) :-
    uk_transfer_permitted([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_complies_with_other_provisions, false)], transfer_permitted, _).
test(power_query_may_not_be_made_is_not_made, fail) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, false)], approval_regulations_may_be_made, _).
test(referral_context_carries_no_provenance, fail) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, unsure)], needs_legal_review(_, Context), []),
    member(provenance(_, _), Context).
test(approved_and_compliant_is_not_refused, fail) :-
    uk_gdpr_international_transfers_assess(approved_and_compliant, uk_gdpr_international_transfers_verdict(transfer_not_permitted, _)).
test(approved_but_not_compliant_is_not_permitted_positively, fail) :-
    uk_gdpr_international_transfers_assess(approved_but_not_compliant, uk_gdpr_international_transfers_verdict(transfer_permitted, _)).
test(may_not_be_made_does_not_cite_the_power, fail) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, false)], approval_regulations_may_not_be_made, PowerCitations),
    member(cite(uk_gdpr_art_45a_1), PowerCitations).
test(restricted_binding_corporate_rules_is_not_permitted_positively, fail) :-
    uk_gdpr_international_transfers_assess(binding_corporate_rules_route_restricted, uk_gdpr_international_transfers_verdict(transfer_permitted, _)).
test(commission_clauses_treated_as_not_issued_is_not_permitted_positively, fail) :-
    uk_gdpr_international_transfers_assess(commission_clauses_treated_as_not_issued, uk_gdpr_international_transfers_verdict(transfer_permitted, _)).
test(public_body_parties_not_satisfied_is_not_permitted_positively, fail) :-
    uk_gdpr_international_transfers_assess(public_body_parties_not_satisfied, uk_gdpr_international_transfers_verdict(transfer_permitted, _)).
test(derogation_not_relied_on_is_not_permitted_positively, fail) :-
    uk_gdpr_international_transfers_assess(derogation_not_relied_on, uk_gdpr_international_transfers_verdict(transfer_permitted, _)).
test(compliance_unsure_is_not_permitted_outright, fail) :-
    uk_gdpr_international_transfers_profile_for(compliance_unsure_after_approval, Profile),
    uk_gdpr_international_transfers_status(Profile, transfer_permitted).
test(approval_unknown_is_not_settled, fail) :-
    uk_gdpr_international_transfers_profile_for(approval_unknown, Profile),
    uk_gdpr_international_transfers_status(Profile, transfer_not_permitted).

cp_test_names([every_subject_resolves_to_its_expected_status, every_subject_has_a_four_item_checklist, every_final_status_is_in_the_status_vocabulary, every_near_miss_control_gets_the_opposite_verdict, safeguards_query_subject, safeguards_query_not_subject, safeguards_query_withdrawn_document_is_not_subject, safeguards_query_case_b, safeguards_query_indeterminate, safeguards_query_referral, safeguards_query_input_problems, condition_query_by_approval, condition_query_by_safeguards, condition_query_by_derogation, condition_query_not_met, condition_query_restriction_settles_not_met, condition_query_indeterminate_names_approval, permitted_query_permitted, permitted_query_not_permitted, permitted_query_indeterminate, permitted_query_referral, power_query_may_be_made, power_query_may_not_be_made, power_query_indeterminate, power_query_referral, power_query_reads_only_its_own_key, referral_context_is_inputs_relied_on_alone, input_check_well_formed_profile, input_check_reports_in_order, approved_and_compliant_is_permitted, approved_but_not_compliant_is_not_permitted, approved_and_compliant_checklist, approved_but_not_compliant_checklist, binding_corporate_rules_route_is_permitted, binding_corporate_rules_route_checklist, restricted_binding_corporate_rules_is_not_permitted, restriction_defeats_point_b_but_not_the_safeguards, commission_clauses_in_force_is_permitted, commission_clauses_in_force_are_safeguards, commission_clauses_treated_as_not_issued_is_not_permitted, commission_clauses_treated_as_not_issued_are_not_safeguards, public_body_case_b_is_permitted, public_body_case_b_is_subject_to_safeguards, public_body_parties_not_satisfied_is_not_permitted, derogation_route_is_permitted, derogation_route_meets_the_condition_by_derogation, derogation_not_relied_on_is_not_permitted, compliance_unsure_goes_to_a_lawyer, approval_unknown_names_the_approval_key, approval_unknown_checklist, unknown_key_is_an_input_problem, duplicate_and_wrong_type_are_reported_in_order, input_problems_reach_every_checklist_item, not_a_list_is_wrong_type_profile, baseline_profile_resolves, status_yields_exactly_one_solution]).
cp_test_fail_names([safeguards_query_subject_is_not_refused, condition_query_not_met_is_not_met_by_derogation, permitted_query_not_permitted_is_not_permitted_positively, power_query_may_not_be_made_is_not_made, referral_context_carries_no_provenance, approved_and_compliant_is_not_refused, approved_but_not_compliant_is_not_permitted_positively, may_not_be_made_does_not_cite_the_power, restricted_binding_corporate_rules_is_not_permitted_positively, commission_clauses_treated_as_not_issued_is_not_permitted_positively, public_body_parties_not_satisfied_is_not_permitted_positively, derogation_not_relied_on_is_not_permitted_positively, compliance_unsure_is_not_permitted_outright, approval_unknown_is_not_settled]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
