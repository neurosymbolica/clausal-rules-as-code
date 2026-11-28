% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [decide_dora_rts_incident_policy_and_detection/2, dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_checklist/2, dora_rts_incident_policy_and_detection_decision_resolvable/1, dora_rts_incident_policy_and_detection_status_values/1, rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_subject/1, dora_rts_incident_policy_and_detection_profile_for/2, dora_rts_incident_policy_and_detection_assess/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_queries, [dora_rts_incident_policy_and_detection_what_if/4]).

fixed_citations([cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_1), cite(eu_reg_2024_1774_art_23_2), cite(eu_reg_2024_1774_art_23_3), cite(eu_reg_2024_1774_art_23_4), cite(eu_reg_2024_1774_art_23_5), cite(eu_reg_2024_1774_art_23_6)]).

same_set(Left, Right) :-
    clausal_msort(Left, Sorted),
    clausal_msort(Right, Sorted).

profile(Subject, Profile) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile).

expected_complete(simplified_framework_entity_case, simplified_framework_entity).
expected_complete(gate_absent_case, indeterminate([financial_entity_is_article_16_1_entity])).
expected_complete(fully_performed_case, complete).
expected_complete(one_duty_failed_case, incomplete).
expected_complete(two_duties_failed_case, incomplete).
expected_complete(policy_and_secure_retention_failed_case, incomplete).
expected_complete(false_and_absent_case, incomplete).
expected_complete(absent_duty_case, indeterminate([criticality_of_affected_services_considered])).
expected_complete(absent_before_unsure_case, indeterminate([alerting_tools_include_automated_alerts_on_data_source_and_log_integrity])).
expected_complete(unsure_referral_case, needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(_Pairs)])).
expected_complete(ill_formed_case, input_problems([wrong_type(financial_entity_is_article_16_1_entity), duplicate_key(ict_related_incident_policy_developed_documented_and_implemented), unknown_key(microenterprise)])).
expected_complete(not_attribute_list_case, input_problems([wrong_type(profile)])).

check_expected(Subject) :-
    expected_complete(Subject, Expected),
    dora_rts_incident_policy_and_detection_assess(Subject, dora_rts_incident_policy_and_detection_verdict(Status, _Citations)),
    Status = Expected.

one_answer_each(Subject) :-
    profile(Subject, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_required(Profile, Result, Citations), Required),
    length(Required, 1),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), Complete),
    length(Complete, 1),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), Outstanding),
    length(Outstanding, 1),
    findall(Problems, dora_rts_incident_policy_and_detection_input_problems(Profile, Problems), Checks),
    length(Checks, 1).

well_formed_subjects([simplified_framework_entity_case, gate_absent_case, fully_performed_case, one_duty_failed_case, two_duties_failed_case, policy_and_secure_retention_failed_case, false_and_absent_case, absent_duty_case, absent_before_unsure_case, unsure_referral_case]).

non_empty_checklist(Subject) :-
    profile(Subject, Profile),
    dora_rts_incident_policy_and_detection_decision_resolvable(Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, [item(_, _, cite(_))|_]).

scored_context([], []).
scored_context([provenance(_, _)|Items], Scored) :-
    scored_context(Items, Scored).
scored_context([inputs_relied_on(Pairs)|Items], [inputs_relied_on(Pairs)|Scored]) :-
    scored_context(Items, Scored).

optional_provenance([]).
optional_provenance([provenance(_, _)]).

test(every_subject_has_an_expected_answer) :-
    findall(Subject, dora_rts_incident_policy_and_detection_subject(Subject), Subjects),
    length(Subjects, 12),
    maplist(check_expected, Subjects).
test(every_query_answers_each_subject_exactly_once) :-
    findall(Subject, dora_rts_incident_policy_and_detection_subject(Subject), Subjects),
    maplist(one_answer_each, Subjects).
test(every_well_formed_subject_has_a_cited_checklist) :-
    well_formed_subjects(Subjects),
    maplist(non_empty_checklist, Subjects).
test(final_statuses_are_in_the_status_values) :-
    dora_rts_incident_policy_and_detection_status_values(StatusValues),
    dora_rts_incident_policy_and_detection_assess(fully_performed_case, dora_rts_incident_policy_and_detection_verdict(Complete, _)),
    member(Complete, StatusValues),
    dora_rts_incident_policy_and_detection_assess(one_duty_failed_case, dora_rts_incident_policy_and_detection_verdict(Incomplete, _)),
    member(Incomplete, StatusValues),
    dora_rts_incident_policy_and_detection_assess(simplified_framework_entity_case, dora_rts_incident_policy_and_detection_verdict(Simplified, _)),
    member(Simplified, StatusValues).
test(fully_performed_is_complete_with_the_fixed_citations) :-
    profile(fully_performed_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, complete, Citations),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(one_duty_failed_is_incomplete) :-
    profile(one_duty_failed_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, incomplete, Citations),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(fully_performed_has_none_outstanding) :-
    profile(fully_performed_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, none_outstanding, Citations),
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(one_duty_failed_lists_that_duty) :-
    profile(one_duty_failed_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding([consideration_of_criticality_of_affected_services]), [cite(eu_reg_2024_1774_art_23_6)]).
test(fully_performed_requires_all_seventeen_duties) :-
    profile(fully_performed_case, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, required(Duties), Citations),
    Duties == [ict_related_incident_policy, documentation_of_incident_management_process, list_of_relevant_contacts, incident_management_mechanisms, retention_of_incident_evidence, analysis_of_significant_or_recurring_incidents, secure_retention_of_incident_evidence, detection_and_response_roles_and_responsibilities, collection_monitoring_and_analysis, identification_of_anomalies_and_alerting_tools, prioritisation_of_alerts, recording_and_evaluation_of_anomalous_activities, automated_alerts_on_data_source_and_log_integrity, protection_of_records_of_anomalous_activities, logging_of_detected_anomalous_activities, consideration_of_incident_detection_criteria, consideration_of_criticality_of_affected_services],
    fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(gate_true_is_simplified_framework_entity_in_every_query) :-
    profile(simplified_framework_entity_case, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_incident_policy_and_detection_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_incident_policy_and_detection_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_is_asked_first_in_every_query) :-
    profile(gate_absent_case, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_incident_policy_and_detection_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_incident_policy_and_detection_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(two_failed_duties_are_listed_in_duty_order) :-
    profile(two_duties_failed_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding(Duties), Citations),
    Duties == [retention_of_incident_evidence, consideration_of_incident_detection_criteria],
    same_set(Citations, [cite(eu_reg_2024_1774_art_22_d), cite(eu_reg_2024_1774_art_23_5)]).
test(policy_and_secure_retention_cite_article_22_once) :-
    profile(policy_and_secure_retention_failed_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding(Duties), Citations),
    Duties == [ict_related_incident_policy, secure_retention_of_incident_evidence],
    Citations == [cite(eu_reg_2024_1774_art_22)].
test(false_decides_before_absent_in_complete) :-
    profile(false_and_absent_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, incomplete, _).
test(false_does_not_end_the_outstanding_query) :-
    profile(false_and_absent_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, indeterminate([information_on_anomalous_activities_recorded_analysed_and_evaluated]), []).
test(absent_duty_is_asked) :-
    profile(absent_duty_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, indeterminate([criticality_of_affected_services_considered]), []),
    rts_incident_policy_and_detection_duties_outstanding(Profile, indeterminate([criticality_of_affected_services_considered]), []).
test(absent_duty_still_lists_the_required_duties) :-
    profile(absent_duty_case, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, required(Duties), _),
    length(Duties, 17).
test(absent_is_named_before_unsure) :-
    profile(absent_before_unsure_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, indeterminate([alerting_tools_include_automated_alerts_on_data_source_and_log_integrity]), []),
    rts_incident_policy_and_detection_duties_outstanding(Profile, indeterminate([alerting_tools_include_automated_alerts_on_data_source_and_log_integrity]), []).
test(unsure_judgement_is_referred_with_all_pairs) :-
    profile(unsure_referral_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 18),
    Pairs = [financial_entity_is_article_16_1_entity - false, ict_related_incident_policy_developed_documented_and_implemented - true|_],
    member(alerts_prioritised_within_expected_resolution_time - unsure, Pairs),
    rts_incident_policy_and_detection_duties_outstanding(Profile, needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(Pairs)]), []).
test(referral_context_holds_the_scored_item_and_at_most_one_provenance) :-
    profile(unsure_referral_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, needs_legal_review(open_textured(Key, cite(CitationKey)), Context), []),
    Key == alerts_prioritised_within_expected_resolution_time,
    CitationKey == eu_reg_2024_1774_art_23_2_c,
    Context = [inputs_relied_on(Pairs)|Optional],
    optional_provenance(Optional),
    scored_context(Context, Scored),
    Scored == [inputs_relied_on(Pairs)].
test(a_provenance_item_is_never_scored) :-
    profile(unsure_referral_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, needs_legal_review(_, [inputs_relied_on(Pairs)|_]), []),
    scored_context([inputs_relied_on(Pairs), provenance(outstanding_route, [cite(eu_reg_2024_1774_art_23_2_c)])], Scored),
    Scored == [inputs_relied_on(Pairs)].
test(ill_formed_profile_problems_in_order) :-
    profile(ill_formed_case, Profile),
    dora_rts_incident_policy_and_detection_input_problems(Profile, [wrong_type(financial_entity_is_article_16_1_entity), duplicate_key(ict_related_incident_policy_developed_documented_and_implemented), unknown_key(microenterprise)]),
    rts_incident_policy_and_detection_duties_required(Profile, input_problems(_), []),
    rts_incident_policy_and_detection_duties_outstanding(Profile, input_problems(_), []).
test(not_an_attribute_list_is_wrong_type_profile) :-
    profile(not_attribute_list_case, Profile),
    dora_rts_incident_policy_and_detection_input_problems(Profile, [wrong_type(profile)]).
test(well_formed_profile_has_no_problem) :-
    profile(fully_performed_case, Profile),
    dora_rts_incident_policy_and_detection_input_problems(Profile, []).
test(unbound_profile_is_wrong_type_profile) :-
    dora_rts_incident_policy_and_detection_input_problems(_, [wrong_type(profile)]).
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(First, true), attribute(Second, true)], Problems),
    Problems = [unknown_key(KeyOne), unknown_key(KeyTwo)],
    KeyOne == First,
    KeyTwo == Second.
test(status_matches_the_complete_query) :-
    profile(one_duty_failed_case, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete),
    decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(incomplete, _)).
test(checklist_marks_the_failed_duty_with_its_citation) :-
    profile(one_duty_failed_case, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, Items),
    length(Items, 17),
    member(item(consideration_of_criticality_of_affected_services, unmet(not_performed), cite(eu_reg_2024_1774_art_23_6)), Items),
    member(item(ict_related_incident_policy, met, cite(eu_reg_2024_1774_art_22)), Items).
test(what_if_repairs_the_failed_duty) :-
    profile(one_duty_failed_case, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, criticality_of_affected_services_considered, true, complete).
test(what_if_breaks_a_performed_duty) :-
    profile(fully_performed_case, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, criticality_of_affected_services_considered, false, incomplete).
test(what_if_supplies_the_absent_gate) :-
    profile(gate_absent_case, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, financial_entity_is_article_16_1_entity, false, complete).

test(ill_formed_profile_gets_no_checklist, fail) :-
    profile(ill_formed_case, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, _).
test(fully_performed_is_not_incomplete, fail) :-
    profile(fully_performed_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, incomplete, _).
test(one_duty_failed_is_not_complete, fail) :-
    profile(one_duty_failed_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, complete, _).
test(gate_true_is_not_incomplete_despite_false_duties, fail) :-
    profile(simplified_framework_entity_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, incomplete, _).
test(gate_false_control_is_not_simplified, fail) :-
    profile(fully_performed_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, simplified_framework_entity, _).
test(gate_absent_is_not_complete, fail) :-
    profile(gate_absent_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, complete, _).
test(false_and_absent_has_no_outstanding_list, fail) :-
    profile(false_and_absent_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding(_), _).
test(absent_before_unsure_is_not_referred, fail) :-
    profile(absent_before_unsure_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, needs_legal_review(_, _), _).
test(unsure_judgement_is_not_complete, fail) :-
    profile(unsure_referral_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, complete, _).
test(two_provenance_items_are_not_an_allowed_context, fail) :-
    optional_provenance([provenance(complete_route, []), provenance(outstanding_route, [])]).
test(ill_formed_profile_gets_no_required_list, fail) :-
    profile(ill_formed_case, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, required(_), _).

cp_test_names([every_subject_has_an_expected_answer, every_query_answers_each_subject_exactly_once, every_well_formed_subject_has_a_cited_checklist, final_statuses_are_in_the_status_values, fully_performed_is_complete_with_the_fixed_citations, one_duty_failed_is_incomplete, fully_performed_has_none_outstanding, one_duty_failed_lists_that_duty, fully_performed_requires_all_seventeen_duties, gate_true_is_simplified_framework_entity_in_every_query, gate_absent_is_asked_first_in_every_query, two_failed_duties_are_listed_in_duty_order, policy_and_secure_retention_cite_article_22_once, false_decides_before_absent_in_complete, false_does_not_end_the_outstanding_query, absent_duty_is_asked, absent_duty_still_lists_the_required_duties, absent_is_named_before_unsure, unsure_judgement_is_referred_with_all_pairs, referral_context_holds_the_scored_item_and_at_most_one_provenance, a_provenance_item_is_never_scored, ill_formed_profile_problems_in_order, not_an_attribute_list_is_wrong_type_profile, well_formed_profile_has_no_problem, unbound_profile_is_wrong_type_profile, two_distinct_unbound_keys_are_two_unknown_keys, status_matches_the_complete_query, checklist_marks_the_failed_duty_with_its_citation, what_if_repairs_the_failed_duty, what_if_breaks_a_performed_duty, what_if_supplies_the_absent_gate]).
cp_test_fail_names([ill_formed_profile_gets_no_checklist, fully_performed_is_not_incomplete, one_duty_failed_is_not_complete, gate_true_is_not_incomplete_despite_false_duties, gate_false_control_is_not_simplified, gate_absent_is_not_complete, false_and_absent_has_no_outstanding_list, absent_before_unsure_is_not_referred, unsure_judgement_is_not_complete, two_provenance_items_are_not_an_allowed_context, ill_formed_profile_gets_no_required_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
