% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(personal_data_breach_occurred, true), attribute(breach_unlikely_to_result_in_risk, false), attribute(party_role, controller), attribute(supervisory_authority_decision_on_communication, no_decision)], Problems),
    Problems == [].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(an_enumeration_value_outside_its_atoms_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, auditor)], Problems),
    Problems == [wrong_type(party_role)].
test(a_key_outside_the_contract_is_unknown_key) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_size, 12)], Problems),
    Problems == [unknown_key(breach_size)].
test(a_repeated_key_is_duplicate_key) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(notification_made_in_writing, true), attribute(notification_made_in_writing, true)], Problems),
    Problems == [duplicate_key(notification_made_in_writing)].
test(the_risk_pair_is_contradictory) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], Problems),
    Problems == [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])].
test(a_consistent_risk_pair_is_not_contradictory) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true)], Problems),
    Problems == [].
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible),
    dif(eligible, not_a_personal_data_breach),
    dif(ineligible, not_a_personal_data_breach).
test(the_requirement_atoms_are_distinct) :-
    dif(in_writing, without_undue_delay),
    dif(in_writing, reasons_for_delay),
    dif(without_undue_delay, reasons_for_delay).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1)]),
    Verdict = breach_notification_verdict_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(je_dp_law_2018_art_20_p_1)].
test(the_referral_term_destructures) :-
    Referral = needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]),
    Referral = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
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
test(the_primary_citation_is_recorded) :-
    citation(je_dp_law_2018_art_20_p_1, Record),
    member(label - Label, Record),
    Label == 'Data Protection (Jersey) Law 2018 Art 20(1)'.
test(the_breach_definition_citation_is_recorded) :-
    citation(je_dp_law_2018_art_1_p_1_def_personaldatabreach, _).
test(the_processor_citation_is_recorded) :-
    citation(je_dp_law_2018_art_22_p_1_g, _).
test(implements_succeeds_for_a_recorded_key) :-
    implements(je_dp_law_2018_art_20_p_2).

test(implements_fails_for_an_unrecorded_key, fail) :-
    implements(je_todo_primary_source).
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(je_todo_primary_source, _).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, an_enumeration_value_outside_its_atoms_is_wrong_type, a_key_outside_the_contract_is_unknown_key, a_repeated_key_is_duplicate_key, the_risk_pair_is_contradictory, a_consistent_risk_pair_is_not_contradictory, the_verdict_atoms_are_distinct, the_requirement_atoms_are_distinct, the_verdict_term_carries_status_and_citations, the_referral_term_destructures, the_period_end_term_destructures, the_primary_citation_is_recorded, the_breach_definition_citation_is_recorded, the_processor_citation_is_recorded, implements_succeeds_for_a_recorded_key]).
cp_test_fail_names([implements_fails_for_an_unrecorded_key, the_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
