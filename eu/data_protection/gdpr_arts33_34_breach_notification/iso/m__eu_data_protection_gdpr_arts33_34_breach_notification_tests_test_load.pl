% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_citations, [citation/2, implements/1]).

test(the_input_check_accepts_an_empty_profile) :-
    gdpr_arts33_34_breach_notification_input_problems([], []).
test(the_input_check_gives_exactly_one_answer) :-
    findall(Problems, gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller)], Problems), Answers),
    Answers == [[]].
test(the_input_check_refuses_a_non_list) :-
    gdpr_arts33_34_breach_notification_input_problems(profile, [wrong_type(profile)]).
test(the_input_check_names_an_unknown_key) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(tier, high)], [unknown_key(tier)]).
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible),
    dif(eligible, not_a_personal_data_breach),
    dif(ineligible, not_a_personal_data_breach).
test(the_requirement_atoms_are_distinct) :-
    dif(without_undue_delay, reasons_for_delay).
test(the_timing_position_atoms_are_distinct) :-
    dif(within_period, after_period),
    dif(same_on_other_reading, after_period_on_other_reading).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)]),
    Verdict = breach_notification_verdict_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(eu_reg_2016_679_art_33_1)].
test(the_not_a_breach_verdict_term_carries_its_citation) :-
    Verdict = breach_notification_verdict_verdict(not_a_personal_data_breach, [cite(eu_reg_2016_679_art_4_12)]),
    Verdict = breach_notification_verdict_verdict(Status, [cite(CitationKey)]),
    Status == not_a_personal_data_breach,
    citation(CitationKey, _Record).
test(the_referral_term_destructures) :-
    Referral = needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]),
    Referral = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == breach_unlikely_to_result_in_risk,
    Pairs == [breach_unlikely_to_result_in_risk - unsure],
    citation(CitationKey, _Record).
test(the_period_end_term_destructures) :-
    PeriodEnd = period_end(date(2025, 11, 3), 11),
    PeriodEnd = period_end(date(Year, Month, Day), EndHour),
    Year == 2025,
    Month == 11,
    Day == 3,
    EndHour == 11.
test(the_timing_position_term_destructures) :-
    Result = timing_position(within_period, after_period_on_other_reading),
    Result = timing_position(Position, Other),
    Position == within_period,
    Other == after_period_on_other_reading.
test(the_primary_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_33_1, _Record).
test(the_breach_definition_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_4_12, _Record).
test(the_periods_citation_is_recorded) :-
    citation(eu_reg_1971_1182_art_3_2_a, _Record).
test(a_recorded_key_implements) :-
    implements(eu_reg_2016_679_art_34_1).

test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _Record).
test(an_unrecorded_key_does_not_implement, fail) :-
    implements(eu_reg_2016_679_art_33).

cp_test_names([the_input_check_accepts_an_empty_profile, the_input_check_gives_exactly_one_answer, the_input_check_refuses_a_non_list, the_input_check_names_an_unknown_key, the_verdict_atoms_are_distinct, the_requirement_atoms_are_distinct, the_timing_position_atoms_are_distinct, the_verdict_term_carries_status_and_citations, the_not_a_breach_verdict_term_carries_its_citation, the_referral_term_destructures, the_period_end_term_destructures, the_timing_position_term_destructures, the_primary_citation_is_recorded, the_breach_definition_citation_is_recorded, the_periods_citation_is_recorded, a_recorded_key_implements]).
cp_test_fail_names([the_placeholder_citation_is_gone, an_unrecorded_key_does_not_implement]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
