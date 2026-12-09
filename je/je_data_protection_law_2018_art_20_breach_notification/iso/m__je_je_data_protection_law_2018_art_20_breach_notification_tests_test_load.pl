% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1)]),
    Verdict = breach_notification_verdict_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(je_dp_law_2018_art_20_p_1)].
test(the_late_verdict_term_carries_both_citations) :-
    Verdict = breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]),
    Verdict = breach_notification_verdict_verdict(notification_requirement_not_met(Requirement), Citations),
    Requirement == reasons_for_delay,
    Citations == [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)].
test(the_referral_term_destructures) :-
    Status = needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == breach_unlikely_to_result_in_risk,
    CitationKey == je_dp_law_2018_art_20_p_1,
    Pairs == [breach_unlikely_to_result_in_risk - unsure].
test(the_period_end_term_destructures) :-
    PeriodEnd = period_end(date(2025, 11, 3), 11),
    PeriodEnd = period_end(date(Year, Month, Day), EndHour),
    Year == 2025,
    Month == 11,
    Day == 3,
    EndHour == 11.
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible),
    dif(eligible, not_a_personal_data_breach),
    dif(ineligible, not_a_personal_data_breach).
test(the_requirement_atoms_are_distinct) :-
    dif(in_writing, without_undue_delay),
    dif(in_writing, reasons_for_delay),
    dif(without_undue_delay, reasons_for_delay).
test(the_position_atoms_are_distinct) :-
    dif(within_72_hours, after_72_hours).
test(the_art_20_p_1_citation_is_recorded) :-
    citation(je_dp_law_2018_art_20_p_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_art_20_p_2_citation_is_recorded) :-
    citation(je_dp_law_2018_art_20_p_2, _).
test(the_breach_definition_citation_is_recorded) :-
    citation(je_dp_law_2018_art_1_p_1_def_personaldatabreach, _).
test(the_processor_duty_marker_resolves) :-
    implements(je_dp_law_2018_art_22_p_1_g).
test(an_empty_profile_loads_with_no_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([], Problems),
    Problems == [].
test(a_non_list_profile_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(a_wrongly_typed_breach_key_is_named) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(personal_data_breach_occurred, maybe)], Problems),
    Problems == [wrong_type(personal_data_breach_occurred)].

test(eligible_is_not_ineligible, fail) :-
    eligible = ineligible.
test(an_unrecorded_citation_does_not_resolve, fail) :-
    citation(je_todo_primary_source, _).

cp_test_names([the_verdict_term_carries_status_and_citations, the_late_verdict_term_carries_both_citations, the_referral_term_destructures, the_period_end_term_destructures, the_verdict_atoms_are_distinct, the_requirement_atoms_are_distinct, the_position_atoms_are_distinct, the_art_20_p_1_citation_is_recorded, the_art_20_p_2_citation_is_recorded, the_breach_definition_citation_is_recorded, the_processor_duty_marker_resolves, an_empty_profile_loads_with_no_problem, a_non_list_profile_is_wrong_type, a_wrongly_typed_breach_key_is_named]).
cp_test_fail_names([eligible_is_not_ineligible, an_unrecorded_citation_does_not_resolve]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
