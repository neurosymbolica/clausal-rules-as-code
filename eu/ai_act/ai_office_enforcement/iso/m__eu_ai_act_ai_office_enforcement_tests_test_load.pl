% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_ai_office_enforcement_kernel, [ai_office_enforcement_input_problems/2]).
:- use_module(m__eu_ai_act_ai_office_enforcement_citations, [citation/2, implements/1]).

test(the_date_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_113, _Record).
test(the_request_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_75a_3, Record),
    Record = [label - _Label, ref - _Reference, verbatim - _Verbatim].
test(the_publication_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_75d_4, _Record).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2024_1689_art_75c_8).
test(the_request_atoms_are_distinct) :-
    dif(request_meets_article_75a_3, request_content_complete_and_copy_still_to_be_sent),
    dif(request_meets_article_75a_3, request_does_not_state_what_article_75a_3_requires),
    dif(request_meets_article_75a_3, not_applicable_on_date).
test(the_permission_and_duty_atoms_are_distinct) :-
    dif(commitments_may_be_made_binding_by_decision, commitments_to_be_rejected_in_a_reasoned_decision),
    dif(may_adopt_a_decision_to_start_an_investigation, operator_to_be_notified_of_the_investigation),
    dif(periodic_penalty_payment_may_be_imposed, no_periodic_penalty_payment_under_article_75c_5).
test(the_fine_tier_atoms_are_distinct) :-
    dif(subject_to_administrative_fines_as_referred_to_in_article_99_4, subject_to_administrative_fines_as_referred_to_in_article_99_5).
test(the_limitation_atoms_are_distinct) :-
    dif(five_years_from_the_day_the_infringement_is_committed, five_years_from_the_day_the_infringement_ceases),
    dif(five_years_from_the_day_the_infringement_ceases, five_years_from_the_day_the_decision_becomes_final).
test(the_verdict_term_carries_query_result_and_citations) :-
    Verdict = ai_office_enforcement_verdict(fine_tier, subject_to_administrative_fines_as_referred_to_in_article_99_5, [cite(eu_reg_2024_1689_art_75c_4)]),
    Verdict = ai_office_enforcement_verdict(QueryName, Result, Citations),
    QueryName == fine_tier,
    Result == subject_to_administrative_fines_as_referred_to_in_article_99_5,
    Citations == [cite(eu_reg_2024_1689_art_75c_4)].
test(the_indeterminate_status_holds_one_key) :-
    Status = indeterminate([investigation_started]),
    Status = indeterminate([MissingKey]),
    MissingKey == investigation_started.
test(the_referral_status_destructures) :-
    Status = needs_legal_review(open_textured(reasonable_grounds_to_suspect_non_compliance, cite(eu_reg_2024_1689_art_75a_2)), [inputs_relied_on([reasonable_grounds_to_suspect_non_compliance - unsure])]),
    Status = needs_legal_review(open_textured(Judgement, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Judgement == reasonable_grounds_to_suspect_non_compliance,
    CitationKey == eu_reg_2024_1689_art_75a_2,
    Pairs == [reasonable_grounds_to_suspect_non_compliance - unsure],
    citation(CitationKey, _Record).
test(the_request_term_destructures) :-
    Request = ai_office_enforcement_request(file_access, [attribute(file_item, other_item_of_the_file)], date(2026, 8, 2)),
    Request = ai_office_enforcement_request(QueryName, Profile, AssessmentDate),
    QueryName == file_access,
    Profile == [attribute(file_item, other_item_of_the_file)],
    AssessmentDate == date(2026, 8, 2).
test(an_empty_profile_has_no_problem) :-
    ai_office_enforcement_input_problems([], Problems),
    Problems == [].
test(a_well_typed_profile_has_no_problem) :-
    ai_office_enforcement_input_problems([attribute(information_request_form, simple_request), attribute(reasonable_grounds_to_suspect_non_compliance, unsure), attribute(investigation_started, false)], Problems),
    Problems == [].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    ai_office_enforcement_input_problems([attribute(investigation_started, unsure)], Problems),
    Problems == [wrong_type(investigation_started)].
test(an_unknown_key_is_named) :-
    ai_office_enforcement_input_problems([attribute(unlisted_key, true)], Problems),
    Problems == [unknown_key(unlisted_key)].
test(a_repeated_key_is_a_duplicate_only) :-
    ai_office_enforcement_input_problems([attribute(file_item, other_item_of_the_file), attribute(file_item, wrong_value)], Problems),
    Problems == [duplicate_key(file_item)].
test(contract_problems_come_before_unknown_keys) :-
    ai_office_enforcement_input_problems([attribute(unlisted_key, true), attribute(conduct_to_be_fined, other_conduct)], Problems),
    Problems == [wrong_type(conduct_to_be_fined), unknown_key(unlisted_key)].
test(a_term_that_is_not_an_attribute_list_is_wrong_type) :-
    ai_office_enforcement_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_foreign_element_is_wrong_type) :-
    ai_office_enforcement_input_problems([attribute(file_item, other_item_of_the_file), stray], Problems),
    Problems == [wrong_type(profile)].

test(the_placeholder_key_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(the_placeholder_key_is_not_implemented, fail) :-
    implements(eu_todo_primary_source).
test(a_crisp_key_given_unsure_is_not_accepted, fail) :-
    ai_office_enforcement_input_problems([attribute(investigation_started, unsure)], []).

cp_test_names([the_date_citation_is_recorded, the_request_citation_is_recorded, the_publication_citation_is_recorded, a_recorded_key_is_implemented, the_request_atoms_are_distinct, the_permission_and_duty_atoms_are_distinct, the_fine_tier_atoms_are_distinct, the_limitation_atoms_are_distinct, the_verdict_term_carries_query_result_and_citations, the_indeterminate_status_holds_one_key, the_referral_status_destructures, the_request_term_destructures, an_empty_profile_has_no_problem, a_well_typed_profile_has_no_problem, a_crisp_key_given_unsure_is_wrong_type, an_unknown_key_is_named, a_repeated_key_is_a_duplicate_only, contract_problems_come_before_unknown_keys, a_term_that_is_not_an_attribute_list_is_wrong_type, a_list_with_a_foreign_element_is_wrong_type]).
cp_test_fail_names([the_placeholder_key_is_not_recorded, the_placeholder_key_is_not_implemented, a_crisp_key_given_unsure_is_not_accepted]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
