% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_policies_and_controls_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_dora_rts_simplified_policies_and_controls, [simplified_policies_and_controls_duties_required/3, simplified_policies_and_controls_duties_complete/3, simplified_policies_and_controls_duties_outstanding/3, decide_dora_rts_simplified_policies_and_controls/2, dora_rts_simplified_policies_and_controls_checklist/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_fixtures, [dora_rts_simplified_policies_and_controls_profile_for/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_queries, [dora_rts_simplified_policies_and_controls_profile_keys/1]).

fixed_citation_set(CitationSet) :-
    sort([cite(eu_reg_2022_2554_art_16_1), cite(eu_reg_2024_1774_art_28_1), cite(eu_reg_2024_1774_art_28_2), cite(eu_reg_2024_1774_art_28_4), cite(eu_reg_2024_1774_art_28_5), cite(eu_reg_2024_1774_art_28_6), cite(eu_reg_2024_1774_art_29_1), cite(eu_reg_2024_1774_art_29_2), cite(eu_reg_2024_1774_art_30_1), cite(eu_reg_2024_1774_art_30_2), cite(eu_reg_2024_1774_art_31_1), cite(eu_reg_2024_1774_art_31_2), cite(eu_reg_2024_1774_art_31_3), cite(eu_reg_2024_1774_art_31_4), cite(eu_reg_2024_1774_art_32_1), cite(eu_reg_2024_1774_art_32_2), cite(eu_reg_2024_1774_art_32_3), cite(eu_reg_2024_1774_art_33), cite(eu_reg_2024_1774_art_34), cite(eu_reg_2024_1774_art_35)], CitationSet).

complete_answers(Subject, Answers) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    findall(Result - Citations, simplified_policies_and_controls_duties_complete(Profile, Result, Citations), Answers).

outstanding_answers(Subject, Answers) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    findall(Result - Citations, simplified_policies_and_controls_duties_outstanding(Profile, Result, Citations), Answers).

required_answers(Subject, Answers) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    findall(Result - Citations, simplified_policies_and_controls_duties_required(Profile, Result, Citations), Answers).

test(all_performed_is_complete_with_the_fixed_citations) :-
    complete_answers(all_duties_performed, Answers),
    Answers = [complete - Citations],
    length(Citations, 20),
    sort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(one_duty_not_performed_is_incomplete_with_the_fixed_citations) :-
    complete_answers(one_duty_not_performed, Answers),
    Answers = [incomplete - Citations],
    sort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(required_reads_out_every_duty_in_order) :-
    required_answers(all_duties_performed, Answers),
    Answers = [required(Duties) - Citations],
    length(Duties, 51),
    Duties = [internal_governance_and_control_framework, management_body_overall_responsibility|_],
    last(Duties, teleworking_and_private_devices),
    sort(Duties, DutySet),
    length(DutySet, 51),
    sort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(required_gate_false_reads_out_its_citation) :-
    required_answers(article_16_1_entity_false, Answers),
    Answers == [not_article_16_1_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(outstanding_gate_false_reads_out_its_citation) :-
    outstanding_answers(article_16_1_entity_false, Answers),
    Answers == [not_article_16_1_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(all_performed_has_none_outstanding) :-
    outstanding_answers(all_duties_performed, Answers),
    Answers = [none_outstanding - Citations],
    sort(Citations, CitationSet),
    fixed_citation_set(CitationSet).
test(two_failing_duties_are_listed_in_duty_order) :-
    outstanding_answers(two_duties_not_performed, Answers),
    Answers = [outstanding(Duties) - Citations],
    Duties == [protection_of_premises_and_data_centres, secure_data_deletion],
    sort(Citations, CitationSet),
    CitationSet == [cite(eu_reg_2024_1774_art_32_2), cite(eu_reg_2024_1774_art_32_3), cite(eu_reg_2024_1774_art_35)].
test(one_failing_duty_cites_its_own_key) :-
    outstanding_answers(one_duty_not_performed, Answers),
    Answers == [outstanding([teleworking_and_private_devices]) - [cite(eu_reg_2024_1774_art_35)]].
test(gate_not_stated_is_asked_in_every_query) :-
    complete_answers(gate_not_stated_with_duty_not_performed, CompleteAnswers),
    outstanding_answers(gate_not_stated_with_duty_not_performed, OutstandingAnswers),
    required_answers(gate_not_stated_with_duty_not_performed, RequiredAnswers),
    CompleteAnswers == [indeterminate([financial_entity_is_article_16_1_entity]) - []],
    OutstandingAnswers == [indeterminate([financial_entity_is_article_16_1_entity]) - []],
    RequiredAnswers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(one_duty_not_stated_is_asked) :-
    complete_answers(one_duty_not_stated, Answers),
    Answers == [indeterminate([user_accountability_ensured]) - []].
test(absent_key_is_read_out_before_the_unsure_one) :-
    complete_answers(unsure_with_later_duty_not_stated, CompleteAnswers),
    outstanding_answers(unsure_with_later_duty_not_stated, OutstandingAnswers),
    CompleteAnswers == [indeterminate([teleworking_and_private_device_measures_implemented]) - []],
    OutstandingAnswers == [indeterminate([teleworking_and_private_device_measures_implemented]) - []].
test(a_false_duty_settles_complete_but_not_outstanding) :-
    complete_answers(duty_not_performed_and_duty_unsure, CompleteAnswers),
    outstanding_answers(duty_not_performed_and_duty_unsure, OutstandingAnswers),
    CompleteAnswers = [incomplete - _],
    OutstandingAnswers = [needs_legal_review(open_textured(user_accountability_ensured, cite(eu_reg_2024_1774_art_33)), [inputs_relied_on(_)]) - []].
test(referral_pairs_are_every_present_pair_in_contract_order) :-
    complete_answers(one_duty_unsure, Answers),
    Answers = [needs_legal_review(open_textured(premises_and_data_centres_protected, cite(eu_reg_2024_1774_art_32_2)), [inputs_relied_on(Pairs)]) - []],
    pairs_keys(Pairs, Keys),
    dora_rts_simplified_policies_and_controls_profile_keys(Keys),
    Pairs = [financial_entity_is_article_16_1_entity - true|_],
    member(premises_and_data_centres_protected - unsure, Pairs).
test(input_problems_read_out_with_no_citation) :-
    complete_answers(gate_unsure, Answers),
    Answers == [input_problems([wrong_type(financial_entity_is_article_16_1_entity)]) - []].
test(the_verdict_carries_a_citation) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    decide_dora_rts_simplified_policies_and_controls(Profile, dora_rts_simplified_policies_and_controls_verdict(complete, [_FirstCitation|_OtherCitations])).
test(the_checklist_reads_out_one_cited_item_per_duty_and_the_gate) :-
    dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_performed, Profile),
    dora_rts_simplified_policies_and_controls_checklist(Profile, Items),
    length(Items, 52),
    member(item(teleworking_and_private_devices, unmet(not_performed), cite(eu_reg_2024_1774_art_35)), Items),
    Items = [item(article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))|_].

cp_test_names([all_performed_is_complete_with_the_fixed_citations, one_duty_not_performed_is_incomplete_with_the_fixed_citations, required_reads_out_every_duty_in_order, required_gate_false_reads_out_its_citation, outstanding_gate_false_reads_out_its_citation, all_performed_has_none_outstanding, two_failing_duties_are_listed_in_duty_order, one_failing_duty_cites_its_own_key, gate_not_stated_is_asked_in_every_query, one_duty_not_stated_is_asked, absent_key_is_read_out_before_the_unsure_one, a_false_duty_settles_complete_but_not_outstanding, referral_pairs_are_every_present_pair_in_contract_order, input_problems_read_out_with_no_citation, the_verdict_carries_a_citation, the_checklist_reads_out_one_cited_item_per_duty_and_the_gate]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
