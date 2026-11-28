% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2, key_state/3, judgement_pairs/3, referral_context/2, timing_context/3]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1)]),
    Verdict = breach_notification_verdict_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(je_dp_law_2018_art_20_p_1)].
test(the_requirement_not_met_term_destructures) :-
    Verdict = notification_requirement_not_met(in_writing),
    Verdict = notification_requirement_not_met(Requirement),
    Requirement == in_writing.
test(the_referral_term_destructures) :-
    Referral = needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]),
    Referral = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == breach_unlikely_to_result_in_risk,
    CitationKey == je_dp_law_2018_art_20_p_1,
    Pairs == [breach_unlikely_to_result_in_risk - unsure].
test(the_obligation_list_destructures) :-
    Obligation = [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))],
    Obligation = [First, Second, Third],
    First = notify_supervisory_authority(cite(FirstKey)),
    Second = document_breach(cite(SecondKey)),
    Third = communicate_to_data_subject(cite(ThirdKey)),
    FirstKey == je_dp_law_2018_art_20_p_1,
    SecondKey == je_dp_law_2018_art_20_p_5,
    ThirdKey == je_dp_law_2018_art_20_p_6.
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible).
test(the_requirement_atoms_are_distinct) :-
    dif(in_writing, without_undue_delay),
    dif(in_writing, reasons_for_delay),
    dif(without_undue_delay, reasons_for_delay).
test(the_content_result_atoms_are_distinct) :-
    dif(all_requirements_met, requirements_not_met([nature_of_breach])),
    dif(requirements_not_met([nature_of_breach]), information_to_follow_in_phases([nature_of_breach])).
test(the_art_20_p_1_citation_is_recorded) :-
    citation(je_dp_law_2018_art_20_p_1, Record),
    Record = [label - _, ref - Reference, verbatim - _],
    Reference == 'jersey-dpl-2018-art20#art20_p1'.
test(the_answer_citations_are_recorded) :-
    implements(je_dp_law_2018_art_20_p_2),
    implements(je_dp_law_2018_art_20_p_3_a),
    implements(je_dp_law_2018_art_20_p_3_d),
    implements(je_dp_law_2018_art_20_p_4),
    implements(je_dp_law_2018_art_20_p_6_a),
    implements(je_dp_law_2018_art_20_p_6_b),
    implements(je_dp_law_2018_art_20_p_7),
    implements(je_dp_law_2018_art_20_p_7_a),
    implements(je_dp_law_2018_art_20_p_7_b),
    implements(je_dp_law_2018_art_20_p_8),
    implements(je_dp_law_2018_art_22_p_1_g).
test(a_well_formed_profile_has_no_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false)], Problems),
    Problems == [].
test(a_wrong_value_is_a_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(notification_made_in_writing, unsure)], Problems),
    Problems == [wrong_type(notification_made_in_writing)].
test(a_present_key_has_its_value) :-
    key_state([attribute(party_role, processor)], party_role, State),
    State == value(processor).
test(an_absent_key_is_absent) :-
    key_state([attribute(party_role, processor)], breach_unlikely_to_result_in_risk, State),
    State == absent.
test(judgement_pairs_drop_crisp_keys_and_keep_contract_order) :-
    judgement_pairs([attribute(breach_likely_to_result_in_high_risk, unsure), attribute(notification_made_in_writing, true), attribute(breach_unlikely_to_result_in_risk, false)], [breach_likely_to_result_in_high_risk, notification_made_in_writing, breach_unlikely_to_result_in_risk], Pairs),
    Pairs == [breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - unsure].
test(the_referral_context_wraps_the_pairs) :-
    referral_context([breach_unlikely_to_result_in_risk - unsure], Context),
    Context == [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])].
test(the_timing_context_puts_hours_first) :-
    timing_context(73, [breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - unsure], Context),
    Context == [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - unsure])].

test(an_unrecorded_citation_does_not_resolve, fail) :-
    citation(je_dp_law_2018_art_20_p_9, _).
test(an_absent_key_has_no_value, fail) :-
    key_state([attribute(party_role, processor)], breach_unlikely_to_result_in_risk, value(_)).

cp_test_names([the_verdict_term_carries_status_and_citations, the_requirement_not_met_term_destructures, the_referral_term_destructures, the_obligation_list_destructures, the_verdict_atoms_are_distinct, the_requirement_atoms_are_distinct, the_content_result_atoms_are_distinct, the_art_20_p_1_citation_is_recorded, the_answer_citations_are_recorded, a_well_formed_profile_has_no_problem, a_wrong_value_is_a_problem, a_present_key_has_its_value, an_absent_key_is_absent, judgement_pairs_drop_crisp_keys_and_keep_contract_order, the_referral_context_wraps_the_pairs, the_timing_context_puts_hours_first]).
cp_test_fail_names([an_unrecorded_citation_does_not_resolve, an_absent_key_has_no_value]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
