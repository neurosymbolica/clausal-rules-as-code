% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_international_transfers_uk_gdpr_international_transfers, [uk_appropriate_safeguards/3, uk_transfer_condition/3, uk_transfer_permitted/3, uk_approval_regulations_power/3, uk_gdpr_international_transfers_status/2, uk_gdpr_international_transfers_status_values/1]).
:- use_module(m__uk_uk_gdpr_international_transfers_fixtures, [uk_gdpr_international_transfers_profile_for/2]).

status_of(Subject, Status) :-
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    uk_gdpr_international_transfers_status(Profile, Status).

test(the_status_table_has_a_near_miss_atom) :-
    uk_gdpr_international_transfers_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_near_miss_atoms_are_status_values) :-
    uk_gdpr_international_transfers_status_values(StatusValues),
    member(transfer_permitted, StatusValues),
    member(transfer_not_permitted, StatusValues).
test(the_baseline_profile_yields_exactly_one_status) :-
    uk_gdpr_international_transfers_profile_for(todo_baseline_subject, Profile),
    findall(Status, uk_gdpr_international_transfers_status(Profile, Status), [_]).
test(approval_route_positive) :-
    status_of(approved_and_compliant, transfer_permitted).
test(approval_route_near_miss) :-
    status_of(approved_but_not_compliant, transfer_not_permitted).
test(binding_corporate_rules_positive) :-
    status_of(binding_corporate_rules_route, transfer_permitted).
test(binding_corporate_rules_restricted_near_miss) :-
    status_of(binding_corporate_rules_route_restricted, transfer_not_permitted).
test(commission_clauses_positive) :-
    status_of(commission_clauses_in_force, transfer_permitted).
test(commission_clauses_treated_as_not_issued_near_miss) :-
    status_of(commission_clauses_treated_as_not_issued, transfer_not_permitted).
test(commission_clauses_in_force_are_safeguards) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, commission_standard_clauses), attribute(commission_clauses_document_status, in_force_at_transfer), attribute(controller_or_processor_considers_test_met, true)], subject_to_appropriate_safeguards, _).
test(commission_clauses_not_in_force_are_no_safeguards) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, commission_standard_clauses), attribute(commission_clauses_document_status, not_in_force_at_transfer)], not_subject_to_appropriate_safeguards, _).
test(public_body_case_b_positive) :-
    status_of(public_body_case_b, transfer_permitted).
test(public_body_parties_not_satisfied_near_miss) :-
    status_of(public_body_parties_not_satisfied, transfer_not_permitted).
test(case_b_needs_a_public_body_instrument) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, binding_corporate_rules), attribute(controller_or_processor_considers_test_met, false), attribute(public_body_parties_consider_test_met, true)], not_subject_to_appropriate_safeguards, _).
test(derogation_positive) :-
    status_of(derogation_route, transfer_permitted).
test(derogation_not_relied_on_near_miss) :-
    status_of(derogation_not_relied_on, transfer_not_permitted).
test(restriction_does_not_touch_approval) :-
    uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_breaches_article_49a_restriction, true)], condition_met_by_approval_regulations, _).
test(restriction_defeats_without_approval) :-
    uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, false), attribute(transfer_breaches_article_49a_restriction, true)], condition_not_met, _).
test(power_positive) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, true)], approval_regulations_may_be_made, _).
test(power_near_miss) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, false)], approval_regulations_may_not_be_made, _).
test(unsure_compliance_is_referred) :-
    status_of(compliance_unsure_after_approval, needs_legal_review(open_textured(transfer_complies_with_other_provisions, cite(uk_gdpr_art_44a_1_b)), _)).
test(settled_compliance_is_decided) :-
    uk_transfer_permitted([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_complies_with_other_provisions, true)], transfer_permitted, _).
test(secretary_view_does_not_change_permission) :-
    uk_transfer_permitted([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_complies_with_other_provisions, true), attribute(secretary_of_state_considers_test_met, false)], transfer_permitted, _).
test(unknown_key_is_refused) :-
    status_of(unknown_key_profile, input_problems([unknown_key(colour)])).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    uk_gdpr_international_transfers_profile_for(todo_baseline_subject, Profile),
    findall(Status, uk_gdpr_international_transfers_status(Profile, Status), [BaselineStatus]),
    uk_gdpr_international_transfers_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uk_gdpr_international_transfers_status(Profile, Other).
test(approval_route_near_miss_is_not_permitted, fail) :-
    status_of(approved_but_not_compliant, transfer_permitted).
test(binding_corporate_rules_restricted_is_not_permitted, fail) :-
    status_of(binding_corporate_rules_route_restricted, transfer_permitted).
test(commission_clauses_treated_as_not_issued_is_not_permitted, fail) :-
    status_of(commission_clauses_treated_as_not_issued, transfer_permitted).
test(commission_clauses_not_in_force_are_not_safeguards, fail) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, commission_standard_clauses), attribute(commission_clauses_document_status, not_in_force_at_transfer), attribute(controller_or_processor_considers_test_met, true)], subject_to_appropriate_safeguards, _).
test(public_body_parties_not_satisfied_is_not_permitted, fail) :-
    status_of(public_body_parties_not_satisfied, transfer_permitted).
test(case_b_does_not_open_for_other_safeguards, fail) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, binding_corporate_rules), attribute(controller_or_processor_considers_test_met, false), attribute(public_body_parties_consider_test_met, true)], subject_to_appropriate_safeguards, _).
test(derogation_not_relied_on_is_not_permitted, fail) :-
    status_of(derogation_not_relied_on, transfer_permitted).
test(restriction_never_defeats_approval, fail) :-
    uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_breaches_article_49a_restriction, true)], condition_not_met, _).
test(power_near_miss_may_not_be_made, fail) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, false)], approval_regulations_may_be_made, _).
test(unsure_compliance_is_never_decided, fail) :-
    status_of(compliance_unsure_after_approval, transfer_permitted).
test(unknown_key_is_never_decided, fail) :-
    status_of(unknown_key_profile, transfer_not_permitted).

cp_test_names([the_status_table_has_a_near_miss_atom, the_near_miss_atoms_are_status_values, the_baseline_profile_yields_exactly_one_status, approval_route_positive, approval_route_near_miss, binding_corporate_rules_positive, binding_corporate_rules_restricted_near_miss, commission_clauses_positive, commission_clauses_treated_as_not_issued_near_miss, commission_clauses_in_force_are_safeguards, commission_clauses_not_in_force_are_no_safeguards, public_body_case_b_positive, public_body_parties_not_satisfied_near_miss, case_b_needs_a_public_body_instrument, derogation_positive, derogation_not_relied_on_near_miss, restriction_does_not_touch_approval, restriction_defeats_without_approval, power_positive, power_near_miss, unsure_compliance_is_referred, settled_compliance_is_decided, secretary_view_does_not_change_permission, unknown_key_is_refused]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, approval_route_near_miss_is_not_permitted, binding_corporate_rules_restricted_is_not_permitted, commission_clauses_treated_as_not_issued_is_not_permitted, commission_clauses_not_in_force_are_not_safeguards, public_body_parties_not_satisfied_is_not_permitted, case_b_does_not_open_for_other_safeguards, derogation_not_relied_on_is_not_permitted, restriction_never_defeats_approval, power_near_miss_may_not_be_made, unsure_compliance_is_never_decided, unknown_key_is_never_decided]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
