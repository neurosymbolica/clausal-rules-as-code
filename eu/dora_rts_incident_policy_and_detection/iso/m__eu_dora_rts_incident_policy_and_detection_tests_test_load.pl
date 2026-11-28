% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_rts_incident_policy_and_detection_verdict(complete, [cite(eu_reg_2024_1774_art_22)]),
    Verdict = dora_rts_incident_policy_and_detection_verdict(Status, Citations),
    Status == complete,
    Citations == [cite(eu_reg_2024_1774_art_22)].
test(the_required_term_carries_its_duties) :-
    Result = required([ict_related_incident_policy, documentation_of_incident_management_process]),
    Result = required(Duties),
    Duties == [ict_related_incident_policy, documentation_of_incident_management_process].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([consideration_of_criticality_of_affected_services]),
    Result = outstanding(Duties),
    Duties == [consideration_of_criticality_of_affected_services].
test(the_indeterminate_term_carries_one_missing_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([MissingKey]),
    MissingKey == financial_entity_is_article_16_1_entity.
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(criticality_of_affected_services_considered, cite(eu_reg_2024_1774_art_23_6)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, criticality_of_affected_services_considered - unsure])]),
    Result = needs_legal_review(open_textured(JudgementKey, Citation), [inputs_relied_on(Pairs)]),
    JudgementKey == criticality_of_affected_services_considered,
    Citation == cite(eu_reg_2024_1774_art_23_6),
    Pairs == [financial_entity_is_article_16_1_entity - false, criticality_of_affected_services_considered - unsure].
test(the_complete_and_incomplete_atoms_are_distinct) :-
    dif(complete, incomplete).
test(the_complete_and_gate_atoms_are_distinct) :-
    dif(complete, simplified_framework_entity).
test(the_incomplete_and_gate_atoms_are_distinct) :-
    dif(incomplete, simplified_framework_entity).
test(the_none_outstanding_and_gate_atoms_are_distinct) :-
    dif(none_outstanding, simplified_framework_entity).
test(the_unsure_value_is_not_a_boolean) :-
    dif(unsure, true),
    dif(unsure, false).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_article_22_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_22, _Record).
test(the_article_23_6_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_23_6, _Record).
test(the_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2024_1774_art_23_2_c).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_rts_incident_policy_and_detection_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(criticality_of_affected_services_considered, unsure)], Problems), Answers),
    Answers == [[]].
test(an_unsure_gate_is_wrong_type) :-
    findall(Problems, dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], Problems), Answers),
    Answers == [[wrong_type(financial_entity_is_article_16_1_entity)]].
test(a_key_outside_the_contract_is_unknown) :-
    findall(Problems, dora_rts_incident_policy_and_detection_input_problems([attribute(outside_key, 7)], Problems), Answers),
    Answers == [[unknown_key(outside_key)]].
test(a_repeated_contract_key_is_duplicate) :-
    findall(Problems, dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, unsure)], Problems), Answers),
    Answers == [[duplicate_key(financial_entity_is_article_16_1_entity)]].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, dora_rts_incident_policy_and_detection_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].

test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).
test(an_unsure_gate_is_not_well_formed, fail) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], []).

cp_test_names([the_verdict_term_carries_status_and_citations, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_carries_one_missing_key, the_referral_term_carries_reason_and_context, the_complete_and_incomplete_atoms_are_distinct, the_complete_and_gate_atoms_are_distinct, the_incomplete_and_gate_atoms_are_distinct, the_none_outstanding_and_gate_atoms_are_distinct, the_unsure_value_is_not_a_boolean, the_gate_citation_is_recorded, the_article_22_citation_is_recorded, the_article_23_6_citation_is_recorded, the_marker_holds_for_a_recorded_key, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, an_unsure_gate_is_wrong_type, a_key_outside_the_contract_is_unknown, a_repeated_contract_key_is_duplicate, a_term_that_is_not_a_list_is_wrong_type_profile]).
cp_test_fail_names([the_marker_fails_for_an_unrecorded_key, an_unsure_gate_is_not_well_formed]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
