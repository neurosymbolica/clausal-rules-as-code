% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, decide_dora_rts_physical_hr_identity_and_access/2, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_checklist/2, dora_rts_physical_hr_identity_and_access_decision_resolvable/1, dora_rts_physical_hr_identity_and_access_status_values/1]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_subject/1, dora_rts_physical_hr_identity_and_access_profile_for/2, dora_rts_physical_hr_identity_and_access_assess/2]).

fixed_six([cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_2), cite(eu_reg_2024_1774_art_19), cite(eu_reg_2024_1774_art_20_1), cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_21)]).

verdict_count(Subject, Count) :-
    findall(Verdict, dora_rts_physical_hr_identity_and_access_assess(Subject, Verdict), Verdicts),
    length(Verdicts, Count).

subject_status(Subject, Status, Citations) :-
    dora_rts_physical_hr_identity_and_access_assess(Subject, dora_rts_physical_hr_identity_and_access_verdict(Status, Citations)).

profile_of(Subject, Profile) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile).

test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, dora_rts_physical_hr_identity_and_access_subject(Subject), Subjects),
    length(Subjects, 13),
    maplist(one_verdict, Subjects).
test(every_query_has_exactly_one_answer_per_subject) :-
    findall(Subject, dora_rts_physical_hr_identity_and_access_subject(Subject), Subjects),
    maplist(one_answer_per_query, Subjects).
test(the_public_interface_resolves_on_the_baseline_fixture) :-
    profile_of(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_required(Profile, required(_), _),
    physical_hr_identity_and_access_duties_complete(Profile, complete, _),
    physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, _).
test(checklist_and_resolvable_hold_on_the_baseline_fixture) :-
    profile_of(all_duties_performed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, [_FirstItem|_OtherItems]),
    dora_rts_physical_hr_identity_and_access_decision_resolvable(Profile).
test(all_duties_performed_is_complete) :-
    subject_status(all_duties_performed, complete, Citations),
    sort(Citations, Sorted),
    fixed_six(Sorted).
test(one_point_duty_failed_is_incomplete) :-
    subject_status(one_point_duty_failed, incomplete, Citations),
    sort(Citations, Sorted),
    fixed_six(Sorted).
test(article_16_1_entity_is_simplified_framework_entity) :-
    subject_status(article_16_1_entity, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(article_16_1_entity_in_every_query) :-
    profile_of(article_16_1_entity, Profile),
    physical_hr_identity_and_access_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    physical_hr_identity_and_access_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_asks_the_gate) :-
    subject_status(gate_absent, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(gate_absent_asks_the_gate_in_every_query) :-
    profile_of(gate_absent, Profile),
    physical_hr_identity_and_access_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    physical_hr_identity_and_access_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(required_lists_all_thirty_six_duties_in_order) :-
    profile_of(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_required(Profile, required(Duties), Citations),
    length(Duties, 36),
    Duties = [physical_and_environmental_security_policy, physical_security_policy_design_basis|_],
    last(Duties, automated_privileged_access_management),
    sort(Citations, Sorted),
    fixed_six(Sorted).
test(one_point_duty_failed_cites_its_point_only) :-
    profile_of(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding([protection_of_premises_data_centres_and_sensitive_areas]), [cite(eu_reg_2024_1774_art_18_2_b)]).
test(article_21_closing_duties_listed_in_order_with_one_citation) :-
    subject_status(article_21_closing_duties_failed, incomplete, _),
    profile_of(article_21_closing_duties_failed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding([access_control_policy, retention_period_for_point_e_i, dedicated_administrative_accounts, automated_privileged_access_management]), [cite(eu_reg_2024_1774_art_21)]).
test(all_duties_performed_has_none_outstanding) :-
    profile_of(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, Citations),
    sort(Citations, Sorted),
    fixed_six(Sorted).
test(failed_and_unsure_is_incomplete) :-
    subject_status(failed_and_unsure, incomplete, Citations),
    sort(Citations, Sorted),
    fixed_six(Sorted).
test(failed_and_unsure_outstanding_refers_the_unsure_duty) :-
    profile_of(failed_and_unsure, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, needs_legal_review(open_textured(physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile, cite(eu_reg_2024_1774_art_18_1)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 37),
    Pairs = [financial_entity_is_article_16_1_entity - false|_].
test(unsure_without_failure_is_referred) :-
    subject_status(unsure_without_failure, needs_legal_review(open_textured(physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, cite(eu_reg_2024_1774_art_18_2_b)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 37).
test(the_referral_context_leaves_provenance_out) :-
    subject_status(unsure_without_failure, needs_legal_review(open_textured(physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, cite(eu_reg_2024_1774_art_18_2_b)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 37).
test(a_referral_context_may_carry_an_unscored_provenance_item) :-
    subject_status(unsure_without_failure, needs_legal_review(open_textured(physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, cite(eu_reg_2024_1774_art_18_2_b)), [inputs_relied_on(Pairs)]), []),
    unsure_reason(Reason),
    Extended = needs_legal_review(Reason, [inputs_relied_on(Pairs), provenance(complete_outcome, [cite(eu_reg_2024_1774_art_18_2_b)])]),
    Extended = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(ExtendedPairs), provenance(Clause, ProvenanceCitations)]),
    Key == physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas,
    CitationKey == eu_reg_2024_1774_art_18_2_b,
    ExtendedPairs == Pairs,
    Clause == complete_outcome,
    ProvenanceCitations == [cite(eu_reg_2024_1774_art_18_2_b)].
test(absent_before_unsure_asks_the_absent_key) :-
    subject_status(absent_before_unsure, indeterminate([access_control_policy_uses_strong_authentication_methods_where_required]), []),
    profile_of(absent_before_unsure, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, indeterminate([access_control_policy_uses_strong_authentication_methods_where_required]), []).
test(gate_given_unsure_is_wrong_type) :-
    subject_status(gate_given_unsure, input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(duplicate_gate_key_is_duplicate_key_only) :-
    subject_status(duplicate_gate_key, input_problems([duplicate_key(financial_entity_is_article_16_1_entity)]), []).
test(unknown_key_given_is_unknown_key) :-
    subject_status(unknown_key_given, input_problems([unknown_key(turnover_band)]), []).
test(contract_problems_come_before_unknown_keys) :-
    profile_of(wrong_type_and_unknown_key, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [wrong_type(access_control_policy_contains_segregation_of_duties), unknown_key(turnover_band)]),
    subject_status(wrong_type_and_unknown_key, input_problems([wrong_type(access_control_policy_contains_segregation_of_duties), unknown_key(turnover_band)]), []).
test(not_an_attribute_list_is_wrong_type_profile) :-
    subject_status(not_an_attribute_list, input_problems([wrong_type(profile)]), []),
    profile_of(not_an_attribute_list, Profile),
    physical_hr_identity_and_access_duties_required(Profile, input_problems([wrong_type(profile)]), []).
test(a_well_formed_subject_has_no_input_problem) :-
    profile_of(all_duties_performed, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []).
test(status_projects_the_verdict) :-
    profile_of(one_point_duty_failed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, incomplete),
    dora_rts_physical_hr_identity_and_access_status_values(StatusValues),
    member(incomplete, StatusValues),
    member(complete, StatusValues),
    member(simplified_framework_entity, StatusValues).
test(decide_and_resolvable_hold) :-
    profile_of(all_duties_performed, Profile),
    decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(complete, _)),
    dora_rts_physical_hr_identity_and_access_decision_resolvable(Profile).
test(checklist_cites_every_duty_including_met_ones) :-
    profile_of(all_duties_performed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, Items),
    length(Items, 36),
    member(item(clear_screen_policy, met, cite(eu_reg_2024_1774_art_18_2_e_ii)), Items).
test(checklist_marks_the_failed_duty_unmet) :-
    profile_of(one_point_duty_failed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, [_FirstItem|_OtherItems]),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, Items),
    member(item(protection_of_premises_data_centres_and_sensitive_areas, unmet(_), cite(eu_reg_2024_1774_art_18_2_b)), Items).

one_verdict(Subject) :-
    verdict_count(Subject, 1).

one_answer_per_query(Subject) :-
    profile_of(Subject, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_required(Profile, Result, Citations), Required),
    length(Required, 1),
    findall(Result - Citations, physical_hr_identity_and_access_duties_complete(Profile, Result, Citations), Complete),
    length(Complete, 1),
    findall(Result - Citations, physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations), Outstanding),
    length(Outstanding, 1),
    findall(Problems, dora_rts_physical_hr_identity_and_access_input_problems(Profile, Problems), Checks),
    length(Checks, 1).

test(all_duties_performed_is_not_incomplete, fail) :-
    subject_status(all_duties_performed, incomplete, _).
test(one_point_duty_failed_is_not_complete, fail) :-
    subject_status(one_point_duty_failed, complete, _).
test(article_16_1_entity_is_not_incomplete, fail) :-
    subject_status(article_16_1_entity, incomplete, _).
test(gate_absent_is_not_complete, fail) :-
    subject_status(gate_absent, complete, _).
test(required_is_not_simplified_when_the_gate_is_false, fail) :-
    profile_of(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_required(Profile, simplified_framework_entity, _).
test(one_point_duty_failed_does_not_cite_the_paragraph, fail) :-
    profile_of(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, _, Citations),
    member(cite(eu_reg_2024_1774_art_18_2), Citations).
test(one_point_duty_failed_is_not_none_outstanding, fail) :-
    profile_of(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, _).
test(unsure_without_failure_is_not_incomplete, fail) :-
    subject_status(unsure_without_failure, incomplete, _).
test(the_referral_context_carries_no_provenance_item, fail) :-
    subject_status(unsure_without_failure, needs_legal_review(open_textured(physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, cite(eu_reg_2024_1774_art_18_2_b)), [inputs_relied_on(_), provenance(_, _)|_]), []).
test(absent_before_unsure_is_not_referred, fail) :-
    subject_status(absent_before_unsure, needs_legal_review(_, _), _).
test(an_input_problem_subject_gets_no_final_answer, fail) :-
    subject_status(unknown_key_given, complete, _).
test(checklist_marks_the_failed_duty_not_met, fail) :-
    profile_of(one_point_duty_failed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, Items),
    member(item(protection_of_premises_data_centres_and_sensitive_areas, met, _), Items).
test(checklist_refuses_an_ill_formed_profile, fail) :-
    profile_of(not_an_attribute_list, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, _).

unsure_reason(open_textured(physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, cite(eu_reg_2024_1774_art_18_2_b))).

cp_test_names([every_subject_has_exactly_one_verdict, every_query_has_exactly_one_answer_per_subject, the_public_interface_resolves_on_the_baseline_fixture, checklist_and_resolvable_hold_on_the_baseline_fixture, all_duties_performed_is_complete, one_point_duty_failed_is_incomplete, article_16_1_entity_is_simplified_framework_entity, article_16_1_entity_in_every_query, gate_absent_asks_the_gate, gate_absent_asks_the_gate_in_every_query, required_lists_all_thirty_six_duties_in_order, one_point_duty_failed_cites_its_point_only, article_21_closing_duties_listed_in_order_with_one_citation, all_duties_performed_has_none_outstanding, failed_and_unsure_is_incomplete, failed_and_unsure_outstanding_refers_the_unsure_duty, unsure_without_failure_is_referred, the_referral_context_leaves_provenance_out, a_referral_context_may_carry_an_unscored_provenance_item, absent_before_unsure_asks_the_absent_key, gate_given_unsure_is_wrong_type, duplicate_gate_key_is_duplicate_key_only, unknown_key_given_is_unknown_key, contract_problems_come_before_unknown_keys, not_an_attribute_list_is_wrong_type_profile, a_well_formed_subject_has_no_input_problem, status_projects_the_verdict, decide_and_resolvable_hold, checklist_cites_every_duty_including_met_ones, checklist_marks_the_failed_duty_unmet]).
cp_test_fail_names([all_duties_performed_is_not_incomplete, one_point_duty_failed_is_not_complete, article_16_1_entity_is_not_incomplete, gate_absent_is_not_complete, required_is_not_simplified_when_the_gate_is_false, one_point_duty_failed_does_not_cite_the_paragraph, one_point_duty_failed_is_not_none_outstanding, unsure_without_failure_is_not_incomplete, the_referral_context_carries_no_provenance_item, absent_before_unsure_is_not_referred, an_input_problem_subject_gets_no_final_answer, checklist_marks_the_failed_duty_not_met, checklist_refuses_an_ill_formed_profile]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
