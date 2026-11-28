% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [decide_selection_criteria_article_58/2, selection_criteria_article_58_status/2, requirement_permission/5, requirement_fulfilment/5, requirement_standing/5, selection_permission_verdict/4, selection_qualification_verdict/4, selection_checklist/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_fixtures, [selection_criteria_article_58_profile_for/2]).

instance_of(Subject, RequirementKind, Profile) :-
    selection_criteria_article_58_profile_for(Subject, [requirement(RequirementKind, Profile)]).

register_citations([cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_a), cite(eu_dir_2014_24_art_58_2), cite(eu_dir_2014_24_art_58_5)]).

experience_citations([cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_c), cite(eu_dir_2014_24_art_58_4), cite(eu_dir_2014_24_art_58_5)]).

turnover_profile(RequiredEuroCents, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, RequiredEuroCents)]).

test(register_met_permission_is_read_out_once) :-
    instance_of(register_met, professional_register, Profile),
    register_citations(Citations),
    findall(Result - Basis - Cited, requirement_permission(Profile, professional_register, Result, Basis, Cited), Answers),
    Answers == [permitted - [all_conditions_met] - Citations].
test(register_met_status_is_read_out_once) :-
    selection_criteria_article_58_profile_for(register_met, Requirements),
    findall(Status, selection_criteria_article_58_status(Requirements, Status), Statuses),
    Statuses == [qualified].
test(the_decision_carries_the_deciding_citations) :-
    selection_criteria_article_58_profile_for(register_not_met, Requirements),
    register_citations(Citations),
    findall(Verdict, decide_selection_criteria_article_58(Requirements, Verdict), Verdicts),
    Verdicts == [selection_criteria_article_58_verdict(not_qualified, Citations)].
test(a_positive_turnover_without_reference_asks_for_the_reference) :-
    turnover_profile(300, Profile),
    findall(Result - Basis - Cited, requirement_permission(Profile, minimum_yearly_turnover, Result, Basis, Cited), Answers),
    Answers == [indeterminate([turnover_reference_value_euro_cents]) - [] - []].
test(a_zero_turnover_needs_no_reference) :-
    turnover_profile(0, Profile),
    findall(Result - Basis, requirement_permission(Profile, minimum_yearly_turnover, Result, Basis, _), Answers),
    Answers == [permitted - [all_conditions_met]].
test(over_the_ceiling_asks_for_the_justification_first) :-
    turnover_profile(201, BaseProfile),
    append(BaseProfile, [attribute(turnover_reference_value_euro_cents, 100)], Profile),
    findall(Result, requirement_permission(Profile, minimum_yearly_turnover, Result, _, _), Results),
    Results == [indeterminate([turnover_excess_duly_justified])].
test(over_the_ceiling_unsure_with_reasons_is_referred) :-
    turnover_profile(201, BaseProfile),
    append(BaseProfile, [attribute(turnover_reference_value_euro_cents, 100), attribute(turnover_excess_duly_justified, unsure), attribute(turnover_main_reasons_indicated, true)], Profile),
    findall(Result, requirement_permission(Profile, minimum_yearly_turnover, Result, _, _), Results),
    Results == [needs_legal_review(open_textured(turnover_excess_duly_justified, cite(eu_dir_2014_24_art_58_3)), [inputs_relied_on([appropriate_to_ensure_capacity - true, related_and_proportionate_to_subject_matter - true, turnover_excess_duly_justified - unsure])])].
test(a_paragraph_four_kind_asks_for_the_conflict_fact) :-
    findall(Result, requirement_fulfilment([attribute(operator_meets_requirement, true)], experience_references, Result, _, _), Results),
    Results == [indeterminate([conflicting_interests_established])].
test(not_met_comes_before_the_missing_conflict_fact) :-
    findall(Result - Basis, requirement_fulfilment([attribute(operator_meets_requirement, false)], other_technical_and_professional_ability, Result, Basis, _), Answers),
    Answers == [not_met - [requirement_found_not_met]].
test(an_unsure_fulfilment_is_referred_with_its_kind_citation) :-
    findall(Result, requirement_fulfilment([attribute(operator_meets_requirement, unsure)], professional_register, Result, _, _), Results),
    Results == [needs_legal_review(open_textured(operator_meets_requirement, cite(eu_dir_2014_24_art_58_2)), [inputs_relied_on([operator_meets_requirement - unsure])])].
test(a_missing_fulfilment_fact_comes_before_a_permission_referral) :-
    findall(Result, requirement_standing([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, unsure), attribute(related_and_proportionate_to_subject_matter, true)], professional_register, Result, _, _), Results),
    Results == [indeterminate([operator_meets_requirement])].
test(the_ranking_puts_a_conflict_over_a_requirement_not_permitted) :-
    selection_criteria_article_58_profile_for(ranked_conflict_over_not_permitted, Requirements),
    experience_citations(Citations),
    findall(Verdict - Deciding - Cited, selection_qualification_verdict(Requirements, Verdict, Deciding, Cited), Answers),
    Answers == [may_be_found_not_qualified - requirement_at(2, experience_references) - Citations].
test(the_ranking_puts_not_met_first) :-
    selection_criteria_article_58_profile_for(ranked_not_met_first, Requirements),
    findall(Verdict - Deciding, selection_qualification_verdict(Requirements, Verdict, Deciding, _), Answers),
    Answers == [not_qualified - requirement_at(1, professional_register)].
test(an_outside_criterion_settles_the_permission_verdict) :-
    selection_criteria_article_58_profile_for(outside_paragraphs_criterion, Requirements),
    findall(Verdict - Deciding - Cited, selection_permission_verdict(Requirements, Verdict, Deciding, Cited), Answers),
    Answers == [not_permitted - requirement_at(1, outside_paragraphs_2_to_4) - [cite(eu_dir_2014_24_art_58_1)]].
test(a_missing_notice_fact_is_asked_by_the_verdict) :-
    selection_criteria_article_58_profile_for(register_notice_absent, Requirements),
    findall(Verdict - Deciding - Cited, selection_qualification_verdict(Requirements, Verdict, Deciding, Cited), Answers),
    Answers == [indeterminate([indicated_in_contract_notice_or_invitation]) - requirement_at(1, professional_register) - []].
test(an_unsure_judgement_is_referred_by_the_verdict) :-
    selection_criteria_article_58_profile_for(register_appropriate_unsure, Requirements),
    findall(Verdict - Deciding, selection_qualification_verdict(Requirements, Verdict, Deciding, _), Answers),
    Answers == [needs_legal_review(open_textured(appropriate_to_ensure_capacity, cite(eu_dir_2014_24_art_58_1)), [inputs_relied_on([appropriate_to_ensure_capacity - unsure, related_and_proportionate_to_subject_matter - true, operator_meets_requirement - true])]) - requirement_at(1, professional_register)].
test(a_badly_typed_instance_is_numbered) :-
    selection_criteria_article_58_profile_for(register_badly_typed, Requirements),
    findall(Verdict - Deciding - Cited, selection_permission_verdict(Requirements, Verdict, Deciding, Cited), Answers),
    Answers == [input_problems([requirement_problems(1, [wrong_type(indicated_in_contract_notice_or_invitation)])]) - no_requirement - []].
test(the_empty_list_is_qualified_once) :-
    findall(Verdict - Deciding - Cited, selection_qualification_verdict([], Verdict, Deciding, Cited), Answers),
    Answers == [qualified - no_requirement - []].
test(the_checklist_row_holds_the_three_answers) :-
    selection_criteria_article_58_profile_for(register_met, Requirements),
    register_citations(Citations),
    findall(ChecklistRows, selection_checklist(Requirements, ChecklistRows), Answers),
    Answers == [[row(1, professional_register, answer(permitted, [all_conditions_met], Citations), answer(met, [requirement_found_met], Citations), answer(met, [requirement_found_met], Citations))]].
test(the_checklist_keeps_list_order) :-
    selection_criteria_article_58_profile_for(ranked_conflict_over_not_permitted, Requirements),
    selection_checklist(Requirements, [row(1, FirstKind, _, _, answer(FirstStanding, _, _)), row(2, SecondKind, _, _, answer(SecondStanding, _, _))]),
    FirstKind == outside_paragraphs_2_to_4,
    FirstStanding == not_permitted,
    SecondKind == experience_references,
    SecondStanding == may_be_found_not_met.

cp_test_names([register_met_permission_is_read_out_once, register_met_status_is_read_out_once, the_decision_carries_the_deciding_citations, a_positive_turnover_without_reference_asks_for_the_reference, a_zero_turnover_needs_no_reference, over_the_ceiling_asks_for_the_justification_first, over_the_ceiling_unsure_with_reasons_is_referred, a_paragraph_four_kind_asks_for_the_conflict_fact, not_met_comes_before_the_missing_conflict_fact, an_unsure_fulfilment_is_referred_with_its_kind_citation, a_missing_fulfilment_fact_comes_before_a_permission_referral, the_ranking_puts_a_conflict_over_a_requirement_not_permitted, the_ranking_puts_not_met_first, an_outside_criterion_settles_the_permission_verdict, a_missing_notice_fact_is_asked_by_the_verdict, an_unsure_judgement_is_referred_by_the_verdict, a_badly_typed_instance_is_numbered, the_empty_list_is_qualified_once, the_checklist_row_holds_the_three_answers, the_checklist_keeps_list_order]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
