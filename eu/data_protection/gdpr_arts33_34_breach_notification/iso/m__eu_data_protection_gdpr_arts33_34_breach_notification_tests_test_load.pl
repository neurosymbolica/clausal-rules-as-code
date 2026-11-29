% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_citations, [citation/2, implements/1]).

test(the_kernel_input_check_loads_and_answers) :-
    gdpr_arts33_34_breach_notification_input_problems([], Problems),
    Problems == [].
test(the_kernel_input_check_refuses_a_non_list) :-
    gdpr_arts33_34_breach_notification_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(the_kernel_input_check_has_exactly_one_answer) :-
    findall(Problems, gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller)], Problems), Answers),
    Answers == [[]].
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible).
test(the_requirement_atoms_are_distinct) :-
    dif(without_undue_delay, reasons_for_delay).
test(the_content_result_atoms_are_distinct) :-
    dif(all_requirements_met, eligible),
    dif(all_requirements_met, ineligible).
test(the_party_roles_are_distinct) :-
    dif(controller, processor).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)]),
    Verdict = breach_notification_verdict_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(eu_reg_2016_679_art_33_1)].
test(the_requirement_not_met_term_destructures) :-
    Verdict = notification_requirement_not_met(without_undue_delay),
    Verdict = notification_requirement_not_met(Requirement),
    Requirement == without_undue_delay.
test(the_indeterminate_status_carries_its_keys) :-
    Status = indeterminate([breach_unlikely_to_result_in_risk]),
    Status = indeterminate(MissingKeys),
    MissingKeys == [breach_unlikely_to_result_in_risk].
test(the_referral_term_destructures) :-
    Status = needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == breach_unlikely_to_result_in_risk,
    CitationKey == eu_reg_2016_679_art_33_1,
    Pairs == [breach_unlikely_to_result_in_risk - unsure].
test(the_period_end_term_destructures) :-
    PeriodEnd = period_end(date(2025, 11, 3), 11),
    PeriodEnd = period_end(date(Year, Month, Day), EndHour),
    Year == 2025,
    Month == 11,
    Day == 3,
    EndHour == 11.
test(the_obligation_list_destructures) :-
    Obligation = [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1))],
    Obligation = [First, Second, Third],
    First = notify_supervisory_authority(cite(FirstKey)),
    Second = document_breach(cite(SecondKey)),
    Third = no_communication_required(cite(ThirdKey)),
    FirstKey == eu_reg_2016_679_art_33_1,
    SecondKey == eu_reg_2016_679_art_33_5,
    ThirdKey == eu_reg_2016_679_art_34_1.
test(the_primary_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_33_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_period_rule_citation_is_recorded) :-
    citation(eu_reg_1971_1182_art_3_2_a, _Record).
test(the_provenance_marker_resolves_a_real_key) :-
    implements(eu_reg_2016_679_art_34_1).

test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _Record).
test(the_provenance_marker_refuses_an_invented_key, fail) :-
    implements(gdpr_art_33).

cp_test_names([the_kernel_input_check_loads_and_answers, the_kernel_input_check_refuses_a_non_list, the_kernel_input_check_has_exactly_one_answer, the_verdict_atoms_are_distinct, the_requirement_atoms_are_distinct, the_content_result_atoms_are_distinct, the_party_roles_are_distinct, the_verdict_term_carries_status_and_citations, the_requirement_not_met_term_destructures, the_indeterminate_status_carries_its_keys, the_referral_term_destructures, the_period_end_term_destructures, the_obligation_list_destructures, the_primary_citation_is_recorded, the_period_rule_citation_is_recorded, the_provenance_marker_resolves_a_real_key]).
cp_test_fail_names([the_placeholder_citation_is_gone, the_provenance_marker_refuses_an_invented_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
