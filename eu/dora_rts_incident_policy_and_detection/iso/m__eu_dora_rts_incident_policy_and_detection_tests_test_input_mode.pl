% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3, dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_status_values/1]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_profile_for/2]).

test(complete_holds_with_the_verdict_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, complete, _Citations).
test(incomplete_holds_with_the_verdict_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_not_performed, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, incomplete, _Citations).
test(simplified_framework_entity_holds_with_citations_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(article_16_1_entity, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_holds_with_the_status_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_absent, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(required_holds_with_a_partial_list_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, required([ict_related_incident_policy, documentation_of_incident_management_process|_]), _Citations).
test(outstanding_holds_with_list_and_citation_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(lead_and_secure_retention_not_performed, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding([ict_related_incident_policy, secure_retention_of_incident_evidence]), [cite(eu_reg_2024_1774_art_22)]).
test(referral_holds_with_the_reason_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_unsure, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(_Pairs)]), []).
test(status_holds_with_the_verdict_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, complete).
test(an_unbound_profile_is_refused) :-
    rts_incident_policy_and_detection_duties_complete(_Profile, Result, Citations),
    Result == input_problems([wrong_type(profile)]),
    Citations == [].
test(a_partial_list_is_refused) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, false)|_Rest], Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_foreign_element_is_refused) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, false), other(element)], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, _Value)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)].
test(a_number_value_is_wrong_type) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(criticality_of_affected_services_considered, 1)], Problems),
    Problems == [wrong_type(criticality_of_affected_services_considered)].
test(a_float_key_is_an_unknown_key) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(7.0, true)], Problems),
    Problems == [unknown_key(7.0)].
test(an_unknown_key_value_is_not_checked) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(entity_size, _Value), attribute(entity_size, 3)], Problems),
    Problems == [unknown_key(entity_size)].
test(a_duplicate_key_is_not_also_wrong_type) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(criticality_of_affected_services_considered, maybe), attribute(criticality_of_affected_services_considered, true)], Problems),
    Problems == [duplicate_key(criticality_of_affected_services_considered)].
test(required_checks_a_duty_key_it_does_not_read) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, true), attribute(prioritisation_of_alerts, true)], Result, Citations),
    Result == input_problems([unknown_key(prioritisation_of_alerts)]),
    Citations == [].

test(a_wrong_bound_verdict_is_rejected, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, incomplete, _Citations).
test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    dora_rts_incident_policy_and_detection_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_incident_policy_and_detection_status(Profile, Other).

cp_test_names([complete_holds_with_the_verdict_bound, incomplete_holds_with_the_verdict_bound, simplified_framework_entity_holds_with_citations_bound, gate_absent_holds_with_the_status_bound, required_holds_with_a_partial_list_bound, outstanding_holds_with_list_and_citation_bound, referral_holds_with_the_reason_bound, status_holds_with_the_verdict_bound, an_unbound_profile_is_refused, a_partial_list_is_refused, a_list_with_a_foreign_element_is_refused, an_unbound_value_of_a_contract_key_is_wrong_type, a_number_value_is_wrong_type, a_float_key_is_an_unknown_key, an_unknown_key_value_is_not_checked, a_duplicate_key_is_not_also_wrong_type, required_checks_a_duty_key_it_does_not_read]).
cp_test_fail_names([a_wrong_bound_verdict_is_rejected, every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
