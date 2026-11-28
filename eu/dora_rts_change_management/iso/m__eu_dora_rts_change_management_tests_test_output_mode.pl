% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_change_management_dora_rts_change_management, [decide_dora_rts_change_management/2, dora_rts_change_management_status/2, ict_change_management_duties_required/3, ict_change_management_duties_complete/3, ict_change_management_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_change_management_fixtures, [dora_rts_change_management_profile_for/2]).

article_17_1_duties([verification_of_ict_security_requirements, independence_of_change_approval_functions, roles_for_specifying_and_planning_changes, roles_for_designing_the_transition, roles_for_controlled_testing_and_finalisation, roles_for_quality_assurance, documentation_of_purpose_and_scope_of_change, documentation_of_implementation_timeline, documentation_of_expected_outcomes, fall_back_procedures_and_responsibilities, management_of_emergency_changes, review_of_emergency_changes_after_implementation, impact_of_change_on_ict_security_measures]).

with_value(Profile, Key, Value, Changed) :-
    select(attribute(Key, _), Profile, Rest),
    append(Rest, [attribute(Key, Value)], Changed).

test(a_credit_institution_is_required_the_thirteen_duties_in_duty_order) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    findall(Result - Citations, ict_change_management_duties_required(Profile, Result, Citations), Answers),
    article_17_1_duties(Duties),
    Answers == [required(Duties) - [cite(eu_reg_2024_1774_art_17_1)]].
test(a_central_securities_depository_after_significant_changes_has_fifteen_duties) :-
    dora_rts_change_management_profile_for(central_securities_depository_testing_performed, Profile),
    findall(Result, ict_change_management_duties_required(Profile, Result, _), [required(Duties)]),
    article_17_1_duties(Base),
    append(Base, [stringent_testing_after_significant_changes, central_securities_depository_involvement_of_parties_in_testing], Expected),
    Duties == Expected.
test(outstanding_lists_failing_duties_in_duty_order) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    with_value(Profile, change_impact_on_ict_security_measures_identified_and_assessed, false, First),
    with_value(First, change_procedures_verify_whether_ict_security_requirements_met, false, Second),
    findall(Result - Citations, ict_change_management_duties_outstanding(Second, Result, Citations), Answers),
    Answers == [outstanding([verification_of_ict_security_requirements, impact_of_change_on_ict_security_measures]) - [cite(eu_reg_2024_1774_art_17_1)]].
test(outstanding_cites_each_paragraph_of_an_outstanding_duty_once) :-
    dora_rts_change_management_profile_for(central_counterparty_parties_not_involved, Profile),
    with_value(Profile, change_procedures_ensure_independence_of_approving_functions, false, Changed),
    findall(Result - Citations, ict_change_management_duties_outstanding(Changed, Result, Citations), [Result - Citations]),
    Result == outstanding([independence_of_change_approval_functions, central_counterparty_involvement_of_parties_in_testing]),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)].
test(the_referral_pairs_are_in_root_order_whatever_the_profile_order) :-
    dora_rts_change_management_profile_for(quality_assurance_unsure, Profile),
    with_value(Profile, financial_entity_is_article_16_1_entity, false, Reordered),
    findall(Result, ict_change_management_duties_complete(Reordered, Result, []), [needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])]),
    Key == change_roles_described_for_effective_quality_assurance,
    Citation == cite(eu_reg_2024_1774_art_17_1),
    Pairs = [financial_entity_is_article_16_1_entity - false, dora_entity_type - credit_institution|_],
    length(Pairs, 15),
    member(change_roles_described_for_effective_quality_assurance - unsure, Pairs).
test(the_verdict_of_a_final_answer_carries_a_citation) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    decide_dora_rts_change_management(Profile, dora_rts_change_management_verdict(complete, [_FirstCitation|_OtherCitations])).
test(the_verdict_of_a_status_carries_no_citation) :-
    dora_rts_change_management_profile_for(gate_absent, Profile),
    decide_dora_rts_change_management(Profile, dora_rts_change_management_verdict(indeterminate([financial_entity_is_article_16_1_entity]), [])).
test(the_absent_gate_profile_yields_exactly_one_status) :-
    dora_rts_change_management_profile_for(gate_absent, Profile),
    findall(Status, dora_rts_change_management_status(Profile, Status), Statuses),
    Statuses == [indeterminate([financial_entity_is_article_16_1_entity])].
test(an_empty_profile_gives_one_answer_per_query) :-
    findall(RequiredResult, ict_change_management_duties_required([], RequiredResult, _), RequiredAnswers),
    findall(CompleteResult, ict_change_management_duties_complete([], CompleteResult, _), CompleteAnswers),
    findall(OutstandingResult, ict_change_management_duties_outstanding([], OutstandingResult, _), OutstandingAnswers),
    RequiredAnswers == [indeterminate([financial_entity_is_article_16_1_entity])],
    CompleteAnswers == [indeterminate([financial_entity_is_article_16_1_entity])],
    OutstandingAnswers == [indeterminate([financial_entity_is_article_16_1_entity])].

cp_test_names([a_credit_institution_is_required_the_thirteen_duties_in_duty_order, a_central_securities_depository_after_significant_changes_has_fifteen_duties, outstanding_lists_failing_duties_in_duty_order, outstanding_cites_each_paragraph_of_an_outstanding_duty_once, the_referral_pairs_are_in_root_order_whatever_the_profile_order, the_verdict_of_a_final_answer_carries_a_citation, the_verdict_of_a_status_carries_no_citation, the_absent_gate_profile_yields_exactly_one_status, an_empty_profile_gives_one_answer_per_query]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
