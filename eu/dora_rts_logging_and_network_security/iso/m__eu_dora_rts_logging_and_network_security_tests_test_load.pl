% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_logging_and_network_security_kernel, [dora_rts_logging_and_network_security_input_problems/2, dora_rts_logging_and_network_security_contract_key/2, dora_rts_logging_and_network_security_pairs/2]).
:- use_module(m__eu_dora_rts_logging_and_network_security_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_logging_and_network_security_verdict(complete, [cite(eu_reg_2024_1774_art_12_1)]),
    Verdict = dora_rts_logging_and_network_security_verdict(Status, Citations),
    Status == complete,
    Citations == [cite(eu_reg_2024_1774_art_12_1)].
test(the_required_result_destructures) :-
    Result = required([logging_procedures_protocols_and_tools, clock_synchronisation]),
    Result = required(Duties),
    Duties == [logging_procedures_protocols_and_tools, clock_synchronisation].
test(the_outstanding_result_destructures) :-
    Result = outstanding([six_monthly_firewall_rule_verification]),
    Result = outstanding(Duties),
    Duties == [six_monthly_firewall_rule_verification].
test(the_indeterminate_status_holds_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([Key]),
    Key == financial_entity_is_article_16_1_entity.
test(the_referral_status_destructures) :-
    Result = needs_legal_review(open_textured(network_connections_encrypted, cite(eu_reg_2024_1774_art_13_e)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, network_connections_encrypted - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]),
    Key == network_connections_encrypted,
    Citation == eu_reg_2024_1774_art_13_e,
    Pairs == [financial_entity_is_article_16_1_entity - false, network_connections_encrypted - unsure].
test(the_completeness_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, simplified_framework_entity),
    dif(incomplete, simplified_framework_entity).
test(the_outstanding_atoms_are_distinct) :-
    dif(none_outstanding, simplified_framework_entity),
    dif(none_outstanding, complete).
test(the_review_duties_are_distinct) :-
    dif(yearly_network_architecture_review, periodic_network_architecture_review).
test(the_gate_citation_is_recorded) :-
    GateKey = eu_reg_2022_2554_art_16_1,
    citation(GateKey, _Record).
test(a_duty_citation_is_recorded) :-
    DutyKey = eu_reg_2024_1774_art_13_i,
    citation(DutyKey, Record),
    member(label - _Label, Record).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2024_1774_art_14_2).
test(the_contract_has_thirty_eight_keys) :-
    findall(Key, dora_rts_logging_and_network_security_contract_key(Key, _), Keys),
    length(Keys, 38).
test(the_contract_has_three_facts) :-
    findall(Key, dora_rts_logging_and_network_security_contract_key(Key, fact), Facts),
    Facts == [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, financial_entity_has_ict_systems_supporting_critical_or_important_functions].
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_logging_and_network_security_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(network_connections_encrypted, unsure)], Problems),
    Problems == [].
test(an_unknown_key_is_a_problem) :-
    dora_rts_logging_and_network_security_input_problems([attribute(made_up_key, true)], Problems),
    Problems == [unknown_key(made_up_key)].
test(pairs_are_in_contract_order) :-
    dora_rts_logging_and_network_security_pairs([attribute(network_connections_encrypted, unsure), attribute(financial_entity_is_article_16_1_entity, false)], Pairs),
    Pairs == [financial_entity_is_article_16_1_entity - false, network_connections_encrypted - unsure].

test(complete_is_not_incomplete, fail) :-
    complete == incomplete.
test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_reg_2024_1774_art_99).

cp_test_names([the_verdict_term_carries_status_and_citations, the_required_result_destructures, the_outstanding_result_destructures, the_indeterminate_status_holds_one_key, the_referral_status_destructures, the_completeness_atoms_are_distinct, the_outstanding_atoms_are_distinct, the_review_duties_are_distinct, the_gate_citation_is_recorded, a_duty_citation_is_recorded, a_recorded_key_is_implemented, the_contract_has_thirty_eight_keys, the_contract_has_three_facts, a_well_formed_profile_has_no_problem, an_unknown_key_is_a_problem, pairs_are_in_contract_order]).
cp_test_fail_names([complete_is_not_incomplete, an_unrecorded_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
