% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2, dora_rts_incident_policy_and_detection_inputs_relied_on/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_citations, [citation/2, implements/1]).

test(the_final_answer_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, none_outstanding),
    dif(complete, simplified_framework_entity),
    dif(incomplete, none_outstanding),
    dif(incomplete, simplified_framework_entity),
    dif(none_outstanding, simplified_framework_entity).
test(the_first_and_last_duty_atoms_are_distinct) :-
    dif(ict_related_incident_policy, consideration_of_criticality_of_affected_services),
    dif(retention_of_incident_evidence, secure_retention_of_incident_evidence).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_incident_policy_and_detection_verdict(complete, [cite(eu_reg_2024_1774_art_22)]),
    Verdict = dora_rts_incident_policy_and_detection_verdict(Status, Citations),
    Status == complete,
    Citations == [cite(eu_reg_2024_1774_art_22)].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([retention_of_incident_evidence, prioritisation_of_alerts]),
    Result = outstanding(Duties),
    Duties == [retention_of_incident_evidence, prioritisation_of_alerts].
test(the_required_term_carries_its_duties) :-
    Result = required([ict_related_incident_policy]),
    Result = required(Duties),
    Duties == [ict_related_incident_policy].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([MissingKey]),
    MissingKey == financial_entity_is_article_16_1_entity.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(criticality_of_affected_services_considered, cite(eu_reg_2024_1774_art_23_6)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, criticality_of_affected_services_considered - unsure])]),
    Result = needs_legal_review(open_textured(JudgementKey, Citation), [inputs_relied_on(Pairs)]),
    JudgementKey == criticality_of_affected_services_considered,
    Citation == cite(eu_reg_2024_1774_art_23_6),
    Pairs == [financial_entity_is_article_16_1_entity - false, criticality_of_affected_services_considered - unsure].
test(the_input_problems_term_destructures) :-
    Result = input_problems([wrong_type(profile)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(the_article_22_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_22, Record),
    Record = [label - _, ref - Reference, verbatim - _],
    Reference == '32024R1774#art_022'.
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_gate_citation_is_implemented) :-
    implements(eu_reg_2022_2554_art_16_1).
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, false)], Problems),
    Problems == [].
test(a_non_list_profile_is_wrong_type) :-
    dora_rts_incident_policy_and_detection_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(the_pairs_are_the_present_contract_pairs) :-
    dora_rts_incident_policy_and_detection_inputs_relied_on([attribute(financial_entity_is_article_16_1_entity, false)], Pairs),
    Pairs == [financial_entity_is_article_16_1_entity - false].

test(a_shortened_citation_is_not_recorded, fail) :-
    citation(art_22, _Record).

cp_test_names([the_final_answer_atoms_are_distinct, the_first_and_last_duty_atoms_are_distinct, the_verdict_term_carries_status_and_citations, the_outstanding_term_carries_its_duties, the_required_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_input_problems_term_destructures, the_article_22_citation_is_recorded, the_gate_citation_is_recorded, the_gate_citation_is_implemented, a_well_formed_profile_has_no_problem, a_non_list_profile_is_wrong_type, the_pairs_are_the_present_contract_pairs]).
cp_test_fail_names([a_shortened_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
