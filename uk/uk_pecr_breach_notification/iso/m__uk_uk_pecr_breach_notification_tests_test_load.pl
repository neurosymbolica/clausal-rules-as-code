% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_citations, [citation/2, implements/1]).

test(the_kernel_input_check_accepts_an_empty_profile) :-
    uk_pecr_breach_notification_input_problems([], Problems),
    Problems == [].
test(the_kernel_input_check_refuses_a_non_list) :-
    uk_pecr_breach_notification_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(the_kernel_input_check_names_the_contradictory_pair) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], Problems),
    Problems == [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])].
test(the_kernel_input_check_has_one_solution) :-
    findall(Problems, uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, true)], Problems), Solutions),
    Solutions == [[]].
test(the_status_atoms_are_distinct) :-
    dif(authority_and_individual_notification_due, authority_notification_due),
    dif(authority_and_individual_notification_due, not_applicable),
    dif(authority_notification_due, not_applicable).
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible),
    dif(eligible, notification_requirement_not_met(without_undue_delay)),
    dif(ineligible, notification_requirement_not_met(without_undue_delay)).
test(the_requirement_atoms_are_distinct) :-
    dif(without_undue_delay, reasons_for_delay),
    dif(without_undue_delay, within_72_hours_where_feasible),
    dif(reasons_for_delay, within_72_hours_where_feasible).
test(the_content_results_are_distinct) :-
    dif(all_requirements_met, requirements_not_met([nature_of_breach])).
test(the_item_atoms_are_distinct) :-
    dif(nature_of_breach, consequences_of_breach),
    dif(nature_of_breach, measures_taken_or_proposed),
    dif(consequences_of_breach, measures_taken_or_proposed),
    dif(contact_point, mitigation_measures_recommendations),
    dif(contact_point, nature_of_breach).
test(the_facade_verdict_term_carries_status_and_citations) :-
    Verdict = uk_pecr_breach_notification_verdict(eligible, [cite(uk_si_2003_2426_reg_5a_2)]),
    Verdict = uk_pecr_breach_notification_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(uk_si_2003_2426_reg_5a_2)].
test(the_requirement_term_destructures) :-
    Verdict = notification_requirement_not_met(reasons_for_delay),
    Verdict = notification_requirement_not_met(Requirement),
    Requirement == reasons_for_delay.
test(the_requirements_not_met_term_destructures) :-
    Result = requirements_not_met([nature_of_breach, contact_point]),
    Result = requirements_not_met(Items),
    Items == [nature_of_breach, contact_point].
test(the_indeterminate_term_destructures) :-
    Result = indeterminate([personal_data_breach_occurred]),
    Result = indeterminate(MissingKeys),
    MissingKeys == [personal_data_breach_occurred].
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)), [inputs_relied_on([personal_data_breach_occurred - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == personal_data_breach_occurred,
    CitationKey == uk_si_2003_2426_reg_2_1,
    Pairs == [personal_data_breach_occurred - unsure].
test(the_input_problems_term_destructures) :-
    Result = input_problems([wrong_type(hours_elapsed)]),
    Result = input_problems([wrong_type(Argument)]),
    Argument == hours_elapsed.
test(the_notification_citation_is_recorded) :-
    citation(uk_si_2003_2426_reg_5a_2, _Record).
test(the_reasons_citation_is_recorded) :-
    citation(uk_si_2003_2426_reg_5a_3a, _Record).
test(the_referral_citations_are_recorded) :-
    citation(uk_si_2003_2426_reg_5a_1, _ServiceProviderRecord),
    citation(uk_si_2003_2426_reg_2_1, _DefinitionRecord).
test(the_content_citations_are_recorded) :-
    citation(uk_si_2003_2426_reg_5a_3, _SubscriberRecord),
    citation(uk_si_2003_2426_reg_5a_4, _AuthorityContentRecord),
    citation(uk_si_2003_2426_reg_5a_5, _SubscriberContentRecord).
test(a_recorded_key_is_implemented) :-
    implements(uk_si_2003_2426_reg_5a_4_a).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(uk_todo_primary_source).

cp_test_names([the_kernel_input_check_accepts_an_empty_profile, the_kernel_input_check_refuses_a_non_list, the_kernel_input_check_names_the_contradictory_pair, the_kernel_input_check_has_one_solution, the_status_atoms_are_distinct, the_verdict_atoms_are_distinct, the_requirement_atoms_are_distinct, the_content_results_are_distinct, the_item_atoms_are_distinct, the_facade_verdict_term_carries_status_and_citations, the_requirement_term_destructures, the_requirements_not_met_term_destructures, the_indeterminate_term_destructures, the_referral_term_destructures, the_input_problems_term_destructures, the_notification_citation_is_recorded, the_reasons_citation_is_recorded, the_referral_citations_are_recorded, the_content_citations_are_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([an_unrecorded_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
