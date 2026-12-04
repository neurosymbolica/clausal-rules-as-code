% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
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
    PeriodEnd = period_end(Day, EndHour),
    Day == date(2026, 12, 4),
    EndHour == 11.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)), [inputs_relied_on([personal_data_breach_occurred - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == personal_data_breach_occurred,
    CitationKey == uk_si_2003_2426_reg_2_1,
    Pairs == [personal_data_breach_occurred - unsure].
test(the_drafters_reading_term_destructures) :-
    Reading = drafters_reading(start_of_hour),
    Reading = drafters_reading(Basis),
    Basis == start_of_hour.
test(the_status_atoms_are_distinct) :-
    dif(authority_and_individual_notification_due, authority_notification_due),
    dif(authority_notification_due, not_applicable),
    dif(authority_and_individual_notification_due, not_applicable).
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible),
    dif(without_undue_delay, reasons_for_delay),
    dif(reasons_for_delay, within_72_hours_where_feasible),
    dif(without_undue_delay, within_72_hours_where_feasible).
test(the_check_atoms_are_distinct) :-
    dif(all_requirements_met, requirements_not_met),
    dif(nature_of_breach, consequences_of_breach),
    dif(consequences_of_breach, measures_taken_or_proposed),
    dif(contact_point, mitigation_measures_recommendations).
test(the_primary_citation_is_recorded) :-
    citation(uk_si_2003_2426_reg_5a_2, _Record).
test(every_answer_citation_is_recorded) :-
    citation(uk_si_2003_2426_reg_5a_3, _),
    citation(uk_si_2003_2426_reg_5a_3a, _),
    citation(uk_si_2003_2426_reg_5a_4, _),
    citation(uk_si_2003_2426_reg_5a_5, _),
    citation(uk_si_2003_2426_reg_5a_1, _),
    citation(uk_si_2003_2426_reg_2_1, _).
test(the_counting_rule_citation_is_recorded) :-
    citation(eu_reg_1971_1182_art_3_2_a, _).
test(the_marker_holds_for_a_recorded_key) :-
    implements(uk_reg_611_2013_art_2_2).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, uk_pecr_breach_notification_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    uk_pecr_breach_notification_input_problems([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, unsure), attribute(protection_measures_demonstrated_to_authority, false)], Problems),
    Problems == [].
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    findall(Problems, uk_pecr_breach_notification_input_problems(profile_term, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_not_a_profile) :-
    uk_pecr_breach_notification_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_judgement_outside_its_type_is_named) :-
    uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, maybe)], Problems),
    Problems == [wrong_type(personal_data_breach_occurred)].
test(unsure_is_outside_a_boolean_key) :-
    uk_pecr_breach_notification_input_problems([attribute(authority_required_individual_notification, unsure)], Problems),
    Problems == [wrong_type(authority_required_individual_notification)].
test(a_repeated_key_is_a_duplicate_only) :-
    uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, true), attribute(personal_data_breach_occurred, maybe)], Problems),
    Problems == [duplicate_key(personal_data_breach_occurred)].
test(a_key_outside_the_contract_is_named) :-
    uk_pecr_breach_notification_input_problems([attribute(breach_severity, high)], Problems),
    Problems == [unknown_key(breach_severity)].
test(the_contradictory_pair_is_refused) :-
    findall(Problems, uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], Problems), Answers),
    Answers == [[contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]].
test(justified_reasons_that_were_given_are_not_contradictory) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, true)], Problems),
    Problems == [].

test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(uk_todo_primary_source).
test(justified_reasons_that_were_given_are_not_refused, fail) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, true)], [_|_]).

cp_test_names([the_verdict_term_carries_status_and_citations, the_requirement_term_destructures, the_period_end_term_destructures, the_referral_term_destructures, the_drafters_reading_term_destructures, the_status_atoms_are_distinct, the_verdict_atoms_are_distinct, the_check_atoms_are_distinct, the_primary_citation_is_recorded, every_answer_citation_is_recorded, the_counting_rule_citation_is_recorded, the_marker_holds_for_a_recorded_key, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_judgement_outside_its_type_is_named, unsure_is_outside_a_boolean_key, a_repeated_key_is_a_duplicate_only, a_key_outside_the_contract_is_named, the_contradictory_pair_is_refused, justified_reasons_that_were_given_are_not_contradictory]).
cp_test_fail_names([the_marker_fails_for_an_unrecorded_key, justified_reasons_that_were_given_are_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
