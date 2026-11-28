% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_uk_gdpr_international_transfers, [uk_appropriate_safeguards/3, uk_transfer_condition/3, uk_transfer_permitted/3, uk_approval_regulations_power/3, decide_uk_gdpr_international_transfers/2, uk_gdpr_international_transfers_status/2, uk_gdpr_international_transfers_checklist/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_fixtures, [uk_gdpr_international_transfers_subject/1, uk_gdpr_international_transfers_profile_for/2]).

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

status_matches(Subject) :-
    expected_status(Subject, Expected),
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    findall(Status, uk_gdpr_international_transfers_status(Profile, Status), Statuses),
    Statuses == [Expected].

test(the_baseline_profile_yields_exactly_one_status) :-
    uk_gdpr_international_transfers_profile_for(todo_baseline_subject, Profile),
    findall(Status, uk_gdpr_international_transfers_status(Profile, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    uk_gdpr_international_transfers_profile_for(todo_baseline_subject, Profile),
    decide_uk_gdpr_international_transfers(Profile, uk_gdpr_international_transfers_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(every_fixture_gets_its_expected_status) :-
    findall(Subject, expected_status(Subject, _), Subjects),
    Subjects = [_|_],
    findall(Subject, status_matches(Subject), Matching),
    Matching == Subjects.
test(every_registered_subject_has_an_expected_status) :-
    findall(Subject, uk_gdpr_international_transfers_subject(Subject), Registered),
    findall(Subject, expected_status(Subject, _), Expected),
    clausal_msort(Registered, SortedRegistered),
    clausal_msort(Expected, SortedExpected),
    SortedRegistered == SortedExpected.
test(permitted_verdict_reads_out_the_article_44a_1_citations) :-
    uk_gdpr_international_transfers_profile_for(approved_and_compliant, Profile),
    decide_uk_gdpr_international_transfers(Profile, uk_gdpr_international_transfers_verdict(Status, Citations)),
    Status == transfer_permitted,
    Citations == [cite(uk_gdpr_art_44a_1), cite(uk_gdpr_art_44a_1_a), cite(uk_gdpr_art_44a_1_b)].
test(not_final_verdict_reads_out_no_citation) :-
    uk_gdpr_international_transfers_profile_for(approval_unknown, Profile),
    decide_uk_gdpr_international_transfers(Profile, uk_gdpr_international_transfers_verdict(_Status, Citations)),
    Citations == [].
test(enumerate_the_permitted_fixtures) :-
    findall(Subject, (uk_gdpr_international_transfers_subject(Subject), uk_gdpr_international_transfers_profile_for(Subject, Profile), uk_gdpr_international_transfers_status(Profile, transfer_permitted)), Subjects),
    sort(Subjects, Sorted),
    Sorted == [approved_and_compliant, binding_corporate_rules_route, commission_clauses_in_force, derogation_route, public_body_case_b].
test(condition_reads_out_the_point_of_article_44a_2) :-
    uk_gdpr_international_transfers_profile_for(binding_corporate_rules_route, BindingProfile),
    uk_transfer_condition(BindingProfile, BindingCondition, _BindingCitations),
    BindingCondition == condition_met_by_appropriate_safeguards,
    uk_gdpr_international_transfers_profile_for(public_body_case_b, PublicProfile),
    uk_transfer_condition(PublicProfile, PublicCondition, _PublicCitations),
    PublicCondition == condition_met_by_appropriate_safeguards,
    uk_gdpr_international_transfers_profile_for(derogation_not_relied_on, MissProfile),
    uk_transfer_condition(MissProfile, MissCondition, MissCitations),
    MissCondition == condition_not_met,
    MissCitations == [cite(uk_gdpr_art_44a_2), cite(uk_gdpr_art_44a_2_a), cite(uk_gdpr_art_44a_2_b), cite(uk_gdpr_art_44a_2_c), cite(uk_gdpr_art_44a_3)].
test(safeguards_empty_profile_reads_out_the_first_missing_key) :-
    uk_appropriate_safeguards([], Result, Citations),
    Result == indeterminate([safeguard_mechanism]),
    Citations == [].
test(safeguards_referral_reads_out_the_pairs) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, public_body_instrument), attribute(controller_or_processor_considers_test_met, false), attribute(public_body_parties_consider_test_met, unsure)], Result, Citations),
    Result == needs_legal_review(open_textured(public_body_parties_consider_test_met, cite(uk_gdpr_art_46_1a_b_ii)), [inputs_relied_on([safeguard_mechanism - public_body_instrument, controller_or_processor_considers_test_met - false, public_body_parties_consider_test_met - unsure])]),
    Citations == [].
test(power_reads_out_its_twenty_two_citations) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, true)], Result, Citations),
    Result == approval_regulations_may_be_made,
    length(Citations, 22).
test(permitted_query_has_one_answer_per_fixture) :-
    findall(Count, (uk_gdpr_international_transfers_subject(Subject), uk_gdpr_international_transfers_profile_for(Subject, Profile), findall(Result, uk_transfer_permitted(Profile, Result, _), Results), length(Results, Count)), Counts),
    sort(Counts, [1]).
test(checklist_reads_out_one_item_per_question) :-
    uk_gdpr_international_transfers_profile_for(approved_and_compliant, Profile),
    findall(Checklist, uk_gdpr_international_transfers_checklist(Profile, Checklist), [Checklist]),
    Checklist = [item(appropriate_safeguards, SafeguardsResult, SafeguardsCitations), item(transfer_condition, ConditionResult, [cite(uk_gdpr_art_44a_2)|_]), item(transfer_permitted, PermittedResult, [cite(uk_gdpr_art_44a_1)|_]), item(approval_regulations_power, PowerResult, [_|_])],
    SafeguardsResult == indeterminate([safeguard_mechanism]),
    SafeguardsCitations == [],
    ConditionResult == condition_met_by_approval_regulations,
    PermittedResult == transfer_permitted,
    PowerResult == approval_regulations_may_be_made.

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, every_fixture_gets_its_expected_status, every_registered_subject_has_an_expected_status, permitted_verdict_reads_out_the_article_44a_1_citations, not_final_verdict_reads_out_no_citation, enumerate_the_permitted_fixtures, condition_reads_out_the_point_of_article_44a_2, safeguards_empty_profile_reads_out_the_first_missing_key, safeguards_referral_reads_out_the_pairs, power_reads_out_its_twenty_two_citations, permitted_query_has_one_answer_per_fixture, checklist_reads_out_one_item_per_question]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
