% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_dora_ict_third_party_contract_policy_assessment_and_exit, [ict_third_party_contract_policy_assessment_and_exit_duties_required/3, ict_third_party_contract_policy_assessment_and_exit_duties_complete/3, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding/3, decide_dora_ict_third_party_contract_policy_assessment_and_exit/2, dora_ict_third_party_contract_policy_assessment_and_exit_status/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_fixtures, [dora_ict_third_party_contract_policy_assessment_and_exit_profile_for/2, dora_ict_third_party_contract_policy_assessment_and_exit_expected/3]).

test(required_with_intra_group_lists_every_duty_in_order) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_with_intra_group, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, Result, Citations), [required(Duties) - Citations]),
    dora_ict_third_party_contract_policy_assessment_and_exit_expected(all_performed_with_intra_group, required, required(ExpectedDuties)),
    Duties == ExpectedDuties,
    length(Duties, 42),
    sort(Citations, SortedCitations),
    length(SortedCitations, 17),
    length(Citations, 17).
test(required_without_intra_group_lists_forty_one_duties) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_without_intra_group, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, Result, Citations), [required(Duties) - Citations]),
    length(Duties, 41),
    sort(Citations, SortedCitations),
    length(SortedCitations, 16).
test(required_with_intra_group_cites_article_7_2) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_with_intra_group, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, _, Citations),
    member(cite(eu_reg_2024_1773_art_7_2), Citations).
test(complete_gives_one_answer_with_the_fixed_citations) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(intra_group_duty_absent_trigger_false, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Result, Citations), [complete - Citations]),
    sort(Citations, SortedCitations),
    length(SortedCitations, 17),
    member(cite(eu_reg_2024_1773_art_7_2), Citations).
test(several_outstanding_duties_come_in_duty_order_with_their_citations) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(several_outstanding, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, Result, Citations), [Result - Citations]),
    Result == outstanding([objective_intra_group_conditions, renewal_process, provider_reports]),
    sort(Citations, SortedCitations),
    sort([cite(eu_reg_2024_1773_art_7_2), cite(eu_reg_2024_1773_art_8_4), cite(eu_reg_2024_1773_art_9_2_a), cite(eu_reg_2024_1773_art_9_2)], ExpectedCitations),
    SortedCitations == ExpectedCitations,
    length(Citations, 4).
test(a_referral_carries_every_present_pair_in_key_order) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(unsure_beside_false, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, Result, Citations), [Result - []]),
    Result = needs_legal_review(open_textured(exit_plan_takes_into_account_listed_circumstances, cite(eu_reg_2024_1773_art_10)), [inputs_relied_on(Pairs)]),
    length(Pairs, 45),
    Pairs = [financial_entity_is_article_16_1_entity - false|_].
test(an_indeterminate_answer_names_one_key_and_cites_nothing) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(trigger_behind_absent_renewal, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Result, Citations), Answers),
    Answers == [indeterminate([policy_specifies_renewal_process]) - []].
test(the_baseline_profile_yields_exactly_one_status) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_with_intra_group, Profile),
    findall(Status, dora_ict_third_party_contract_policy_assessment_and_exit_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_a_citation) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_with_intra_group, Profile),
    decide_dora_ict_third_party_contract_policy_assessment_and_exit(Profile, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(complete, [_FirstCitation|_OtherCitations])).

test(required_without_intra_group_does_not_cite_article_7_2, fail) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_without_intra_group, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, _, Citations),
    member(cite(eu_reg_2024_1773_art_7_2), Citations).
test(required_never_cites_a_lettered_point, fail) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_with_intra_group, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, _, Citations),
    member(cite(eu_reg_2024_1773_art_6_1_a), Citations).

cp_test_names([required_with_intra_group_lists_every_duty_in_order, required_without_intra_group_lists_forty_one_duties, required_with_intra_group_cites_article_7_2, complete_gives_one_answer_with_the_fixed_citations, several_outstanding_duties_come_in_duty_order_with_their_citations, a_referral_carries_every_present_pair_in_key_order, an_indeterminate_answer_names_one_key_and_cites_nothing, the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation]).
cp_test_fail_names([required_without_intra_group_does_not_cite_article_7_2, required_never_cites_a_lettered_point]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
