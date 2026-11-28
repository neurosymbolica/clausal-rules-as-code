% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_kernel, [data_act_exceptional_need_data_sharing_input_problems/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    data_act_exceptional_need_data_sharing_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(requester_kind, public_sector_body), attribute(need_limited_in_time_and_scope, unsure), attribute(data_holder_is_legal_person_not_public_sector_body, true), attribute(working_days_from_receipt_to_decline, 5), attribute(request_made_under, article_15_1_a), attribute(received_data_act_kind, own_use)], Problems),
    Problems == [].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    data_act_exceptional_need_data_sharing_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    data_act_exceptional_need_data_sharing_input_problems(_Unbound, Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_non_attribute_element_is_wrong_type_profile) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(requester_kind, commission), requester_kind - commission], Problems),
    Problems == [wrong_type(profile)].
test(unsure_is_outside_the_boolean_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(data_holder_is_legal_person_not_public_sector_body, unsure)], Problems),
    Problems == [wrong_type(data_holder_is_legal_person_not_public_sector_body)].
test(a_negative_integer_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(working_days_from_receipt_to_decline, -1)], Problems),
    Problems == [wrong_type(working_days_from_receipt_to_decline)].
test(an_unknown_enum_atom_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(requester_kind, private_company)], Problems),
    Problems == [wrong_type(requester_kind)].
test(a_repeated_contract_key_is_duplicate_only) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(public_emergency_exists, true), attribute(public_emergency_exists, maybe)], Problems),
    Problems == [duplicate_key(public_emergency_exists)].
test(contract_problems_come_before_unknown_keys) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(surplus_key, true), attribute(request_made_under, article_16), attribute(surplus_key, false)], Problems),
    Problems == [wrong_type(request_made_under), unknown_key(surplus_key)].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = data_act_exceptional_need_data_sharing_verdict(data_must_be_made_available, [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_18_1)]),
    Verdict = data_act_exceptional_need_data_sharing_verdict(Status, Citations),
    Status == data_must_be_made_available,
    Citations == [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_18_1)].
test(the_referral_term_builds_and_destructures) :-
    Result = needs_legal_review(open_textured(decline_without_undue_delay, cite(eu_reg_2023_2854_art_18_2)), [inputs_relied_on([request_made_under - article_15_1_a, decline_without_undue_delay - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == decline_without_undue_delay,
    CitationKey == eu_reg_2023_2854_art_18_2,
    Pairs == [request_made_under - article_15_1_a, decline_without_undue_delay - unsure].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([request_made_under]),
    Result = indeterminate([MissingKey]),
    MissingKey == request_made_under.
test(the_duty_atoms_are_distinct) :-
    dif(data_must_be_made_available, request_may_be_declined),
    dif(request_may_be_declined, no_duty),
    dif(no_duty, not_applicable),
    dif(data_must_be_made_available, no_duty).
test(the_need_atoms_are_distinct) :-
    dif(exceptional_need_public_emergency, exceptional_need_other),
    dif(exceptional_need_other, no_exceptional_need).
test(the_decline_atoms_are_distinct) :-
    dif(decline_in_time, decline_out_of_time).
test(the_compensation_atoms_are_distinct) :-
    dif(free_of_charge, fair_compensation_due),
    dif(fair_compensation_due, fair_compensation_due_if_claimed),
    dif(fair_compensation_due_if_claimed, no_compensation).
test(the_decline_period_citation_is_recorded) :-
    citation(eu_reg_2023_2854_art_18_2, Record),
    Record = [label - _Label, ref - _Reference, verbatim - _Verbatim].
test(the_obligation_citation_is_recorded) :-
    citation(eu_reg_2023_2854_art_14_t1, _Record).
test(the_cross_border_citation_is_recorded) :-
    citation(eu_reg_2023_2854_art_22_3, _Record).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2023_2854_art_20_4).

test(a_misspelt_key_is_not_implemented, fail) :-
    implements(eu_reg_2023_2854_art_20_44).
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_list_with_a_non_attribute_element_is_wrong_type_profile, unsure_is_outside_the_boolean_type, a_negative_integer_is_wrong_type, an_unknown_enum_atom_is_wrong_type, a_repeated_contract_key_is_duplicate_only, contract_problems_come_before_unknown_keys, the_verdict_term_carries_status_and_citations, the_referral_term_builds_and_destructures, the_indeterminate_term_names_one_key, the_duty_atoms_are_distinct, the_need_atoms_are_distinct, the_decline_atoms_are_distinct, the_compensation_atoms_are_distinct, the_decline_period_citation_is_recorded, the_obligation_citation_is_recorded, the_cross_border_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([a_misspelt_key_is_not_implemented, the_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
