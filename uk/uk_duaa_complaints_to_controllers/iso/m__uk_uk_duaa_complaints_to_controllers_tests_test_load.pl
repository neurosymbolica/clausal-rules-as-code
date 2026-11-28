% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_kernel, [uk_duaa_complaints_to_controllers_input_problems/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_citations, [citation/2, implements/1]).

test(the_kernel_input_check_loads_and_accepts_an_empty_profile) :-
    uk_duaa_complaints_to_controllers_input_problems([], []).
test(the_kernel_input_check_has_exactly_one_solution) :-
    findall(Problems, uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, true)], Problems), Solutions),
    Solutions == [[]].
test(the_kernel_input_check_names_a_wrong_type) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, unsure)], [wrong_type(is_a_controller)]).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = uk_duaa_complaints_to_controllers_verdict(duty_met, [cite(uk_dpa_2018_s_164a_2)]),
    Verdict = uk_duaa_complaints_to_controllers_verdict(Status, Citations),
    Status == duty_met,
    Citations == [cite(uk_dpa_2018_s_164a_2)].
test(a_not_final_verdict_carries_no_citations) :-
    Verdict = uk_duaa_complaints_to_controllers_verdict(indeterminate([is_a_controller]), []),
    Verdict = uk_duaa_complaints_to_controllers_verdict(indeterminate(MissingKeys), Citations),
    MissingKeys == [is_a_controller],
    Citations == [].
test(the_referral_term_destructures) :-
    Status = needs_legal_review(open_textured(steps_taken_to_facilitate_complaints, cite(uk_dpa_2018_s_164a_2)), [inputs_relied_on([steps_taken_to_facilitate_complaints - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == steps_taken_to_facilitate_complaints,
    CitationKey == uk_dpa_2018_s_164a_2,
    Pairs == [steps_taken_to_facilitate_complaints - unsure].
test(the_input_problems_term_destructures) :-
    Status = input_problems([duplicate_key(is_a_controller), wrong_type(receipt_date), unknown_key(other)]),
    Status = input_problems(Problems),
    Problems == [duplicate_key(is_a_controller), wrong_type(receipt_date), unknown_key(other)].
test(the_facilitation_atoms_are_distinct) :-
    dif(not_a_controller, duty_met),
    dif(not_a_controller, duty_not_met),
    dif(duty_met, duty_not_met).
test(the_acknowledgement_atoms_are_distinct) :-
    dif(complaint_received_before_19_june_2026, not_a_complaint_under_section_164a),
    dif(acknowledged_within_period, acknowledged_after_period),
    dif(acknowledgement_period_running, acknowledgement_period_expired),
    dif(acknowledged_within_period, acknowledgement_period_running),
    dif(acknowledged_after_period, acknowledgement_period_expired),
    dif(complaint_received_before_19_june_2026, acknowledged_within_period).
test(the_argument_atom_is_not_a_judgement_value) :-
    dif(not_acknowledged, unsure),
    dif(not_acknowledged, false).
test(the_facilitation_citation_is_recorded) :-
    citation(uk_dpa_2018_s_164a_2, _Record).
test(the_acknowledgement_citation_is_recorded) :-
    citation(uk_dpa_2018_s_164a_3, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_transitional_citation_is_recorded) :-
    citation(uk_si_2026_82_reg_7, _Record).
test(the_operative_keys_are_implemented) :-
    implements(uk_dpa_2018_s_164a_4_a),
    implements(uk_dpa_2018_s_164a_4_b),
    implements(uk_dpa_2018_s_164a_5_a),
    implements(uk_dpa_2018_s_164a_5_b),
    implements(uk_si_2026_82_reg_3),
    implements(uk_si_2026_82_reg_3_a).

test(a_wrong_type_profile_is_not_accepted, fail) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, unsure)], []).
test(two_different_verdict_atoms_do_not_unify, fail) :-
    duty_met = duty_not_met.
test(there_is_no_article_77a_citation, fail) :-
    citation(uk_gdpr_art_77a, _Record).

cp_test_names([the_kernel_input_check_loads_and_accepts_an_empty_profile, the_kernel_input_check_has_exactly_one_solution, the_kernel_input_check_names_a_wrong_type, the_verdict_term_carries_status_and_citations, a_not_final_verdict_carries_no_citations, the_referral_term_destructures, the_input_problems_term_destructures, the_facilitation_atoms_are_distinct, the_acknowledgement_atoms_are_distinct, the_argument_atom_is_not_a_judgement_value, the_facilitation_citation_is_recorded, the_acknowledgement_citation_is_recorded, the_transitional_citation_is_recorded, the_operative_keys_are_implemented]).
cp_test_fail_names([a_wrong_type_profile_is_not_accepted, two_different_verdict_atoms_do_not_unify, there_is_no_article_77a_citation]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
