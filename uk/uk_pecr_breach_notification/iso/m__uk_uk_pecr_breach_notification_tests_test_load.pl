% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_citations, [citation/2, implements/1]).

test(the_kernel_input_check_accepts_the_empty_profile) :-
    uk_pecr_breach_notification_input_problems([], []).
test(the_kernel_input_check_accepts_a_well_formed_profile) :-
    uk_pecr_breach_notification_input_problems([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, unsure)], []).
test(the_kernel_input_check_refuses_a_term_that_is_not_a_profile) :-
    uk_pecr_breach_notification_input_problems(profile, [wrong_type(profile)]).
test(the_kernel_input_check_has_exactly_one_answer) :-
    findall(Problems, uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, true)], Problems), Answers),
    Answers == [[]].
test(the_status_atoms_are_distinct) :-
    dif(authority_and_individual_notification_due, authority_notification_due),
    dif(authority_notification_due, not_applicable),
    dif(authority_and_individual_notification_due, not_applicable).
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible).
test(the_requirement_atoms_are_distinct) :-
    dif(without_undue_delay, reasons_for_delay),
    dif(reasons_for_delay, within_72_hours_where_feasible),
    dif(without_undue_delay, within_72_hours_where_feasible).
test(the_position_atoms_are_distinct) :-
    dif(within_72_hours, after_72_hours).
test(the_facade_verdict_term_carries_status_and_citations) :-
    Verdict = uk_pecr_breach_notification_verdict(authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]),
    Verdict = uk_pecr_breach_notification_verdict(Status, Citations),
    Status == authority_notification_due,
    Citations == [cite(uk_si_2003_2426_reg_5a_2)].
test(the_requirement_term_destructures) :-
    Verdict = notification_requirement_not_met(reasons_for_delay),
    Verdict = notification_requirement_not_met(Requirement),
    Requirement == reasons_for_delay.
test(the_period_end_term_destructures) :-
    PeriodEnd = period_end(date(2026, 12, 4), 11),
    PeriodEnd = period_end(date(Year, Month, Day), EndHour),
    Year == 2026,
    Month == 12,
    Day == 4,
    EndHour == 11.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)), [inputs_relied_on([personal_data_breach_occurred - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == personal_data_breach_occurred,
    CitationKey == uk_si_2003_2426_reg_2_1,
    Pairs == [personal_data_breach_occurred - unsure].
test(the_reading_term_destructures) :-
    Reading = drafters_reading(start_of_hour),
    Reading = drafters_reading(Argument),
    Argument == start_of_hour.
test(the_primary_citation_is_recorded) :-
    citation(uk_si_2003_2426_reg_5a_2, _Record).
test(the_reasons_for_delay_citation_is_recorded) :-
    citation(uk_si_2003_2426_reg_5a_3a, _Record).
test(the_citation_record_has_label_ref_and_verbatim) :-
    citation(uk_si_2003_2426_reg_5a_3a, [label - _Label, ref - _Reference, verbatim - Verbatim]),
    Verbatim == 'Where notification under paragraph (2) is not made within 72 hours, it must be accompanied by reasons for the delay.'.
test(a_recorded_key_is_implemented) :-
    implements(uk_si_2003_2426_reg_5a_4).

test(the_kernel_input_check_does_not_accept_a_term_that_is_not_a_profile, fail) :-
    uk_pecr_breach_notification_input_problems(profile, []).
test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(uk_si_2003_2426_reg_5a_99).

cp_test_names([the_kernel_input_check_accepts_the_empty_profile, the_kernel_input_check_accepts_a_well_formed_profile, the_kernel_input_check_refuses_a_term_that_is_not_a_profile, the_kernel_input_check_has_exactly_one_answer, the_status_atoms_are_distinct, the_verdict_atoms_are_distinct, the_requirement_atoms_are_distinct, the_position_atoms_are_distinct, the_facade_verdict_term_carries_status_and_citations, the_requirement_term_destructures, the_period_end_term_destructures, the_referral_term_destructures, the_reading_term_destructures, the_primary_citation_is_recorded, the_reasons_for_delay_citation_is_recorded, the_citation_record_has_label_ref_and_verbatim, a_recorded_key_is_implemented]).
cp_test_fail_names([the_kernel_input_check_does_not_accept_a_term_that_is_not_a_profile, an_unrecorded_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
