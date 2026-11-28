% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, decide_dora_rts_physical_hr_identity_and_access/2, dora_rts_physical_hr_identity_and_access_status/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_profile_for/2]).

query_answers(required, Subject, Answers) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_required(Profile, Result, Citations), Answers).
query_answers(complete, Subject, Answers) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_complete(Profile, Result, Citations), Answers).
query_answers(outstanding, Subject, Answers) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations), Answers).

sorted_fixed_citations(Sorted) :-
    sort([cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_2), cite(eu_reg_2024_1774_art_19), cite(eu_reg_2024_1774_art_20_1), cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_21)], Sorted).

duty_order([physical_and_environmental_security_policy, physical_security_policy_design_basis, reference_to_physical_access_controls_section, protection_of_premises_data_centres_and_sensitive_areas, securing_of_ict_assets_within_and_outside_premises, appropriate_maintenance_of_assets_and_access_control_devices, clear_desk_policy_for_papers, clear_screen_policy, protection_of_unattended_ict_assets, ict_security_responsibilities, staff_informed_of_and_adhering_to_ict_security_policies, staff_aware_of_reporting_channels, return_of_assets_upon_termination_of_employment, identity_management_policies_and_procedures, unique_identity_for_each_user_account, identity_and_account_lifecycle_management_process, records_of_identity_assignments, automated_identity_lifecycle_solutions, access_control_policy, need_to_know_and_least_privilege_access_rights, segregation_of_duties, user_accountability, restrictions_of_access_to_ict_assets, roles_for_granting_reviewing_and_revoking_access, privileged_emergency_and_administrator_access, withdrawal_of_access_rights, update_of_access_rights, authentication_methods_commensurate_to_classification_and_risk, strong_authentication_methods, identification_and_logging_of_authorised_persons, physical_access_rights_to_critical_ict_assets, monitoring_of_physical_access, review_of_physical_access_rights, retention_period_for_point_e_i, dedicated_administrative_accounts, automated_privileged_access_management]).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    findall(Status, dora_rts_physical_hr_identity_and_access_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_a_citation) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(complete, [_FirstCitation|_OtherCitations])).
test(required_gives_every_duty_in_duty_order) :-
    query_answers(required, all_duties_performed, Answers),
    Answers = [required(DutyNames) - Citations],
    duty_order(Expected),
    DutyNames == Expected,
    sorted_fixed_citations(Sorted),
    sort(Citations, Sorted).
test(required_reads_no_judgement) :-
    query_answers(required, failed_and_unsure, Answers),
    Answers = [required(DutyNames) - _],
    length(DutyNames, 36).
test(required_gate_true) :-
    query_answers(required, article_16_1_entity, Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(required_gate_absent) :-
    query_answers(required, gate_absent, Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(complete_when_every_duty_is_performed) :-
    query_answers(complete, all_duties_performed, Answers),
    Answers = [complete - Citations],
    sorted_fixed_citations(Sorted),
    sort(Citations, Sorted).
test(incomplete_when_one_duty_fails) :-
    query_answers(complete, one_point_duty_failed, Answers),
    Answers = [incomplete - Citations],
    sorted_fixed_citations(Sorted),
    sort(Citations, Sorted).
test(incomplete_decides_before_an_unsure_judgement) :-
    query_answers(complete, failed_and_unsure, Answers),
    Answers = [incomplete - Citations],
    length(Citations, 6).
test(complete_gate_true) :-
    query_answers(complete, article_16_1_entity, Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(complete_gate_absent) :-
    query_answers(complete, gate_absent, Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(complete_asks_an_absent_key_before_an_unsure_one) :-
    query_answers(complete, absent_before_unsure, Answers),
    Answers == [indeterminate([access_control_policy_uses_strong_authentication_methods_where_required]) - []].
test(complete_refers_the_unsure_judgement) :-
    query_answers(complete, unsure_without_failure, Answers),
    Answers = [needs_legal_review(open_textured(JudgementKey, Citation), [inputs_relied_on(Pairs)]) - Citations],
    JudgementKey == physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas,
    Citation == cite(eu_reg_2024_1774_art_18_2_b),
    Citations == [],
    length(Pairs, 37),
    member(physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas - unsure, Pairs).
test(none_outstanding_when_every_duty_is_performed) :-
    query_answers(outstanding, all_duties_performed, Answers),
    Answers = [none_outstanding - Citations],
    sorted_fixed_citations(Sorted),
    sort(Citations, Sorted).
test(outstanding_cites_the_point_key_only) :-
    query_answers(outstanding, one_point_duty_failed, Answers),
    Answers == [outstanding([protection_of_premises_data_centres_and_sensitive_areas]) - [cite(eu_reg_2024_1774_art_18_2_b)]].
test(outstanding_article_21_duties_cite_the_article_once) :-
    query_answers(outstanding, article_21_closing_duties_failed, Answers),
    Answers = [outstanding(DutyNames) - Citations],
    DutyNames == [access_control_policy, retention_period_for_point_e_i, dedicated_administrative_accounts, automated_privileged_access_management],
    sort(Citations, [cite(eu_reg_2024_1774_art_21)]),
    length(Citations, 1).
test(outstanding_refers_despite_a_false_duty) :-
    query_answers(outstanding, failed_and_unsure, Answers),
    Answers = [needs_legal_review(open_textured(JudgementKey, Citation), [inputs_relied_on(Pairs)]) - Citations],
    JudgementKey == physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile,
    Citation == cite(eu_reg_2024_1774_art_18_1),
    Citations == [],
    length(Pairs, 37),
    Pairs = [financial_entity_is_article_16_1_entity - false|_].
test(outstanding_asks_an_absent_key_before_an_unsure_one) :-
    query_answers(outstanding, absent_before_unsure, Answers),
    Answers == [indeterminate([access_control_policy_uses_strong_authentication_methods_where_required]) - []].
test(outstanding_gate_true) :-
    query_answers(outstanding, article_16_1_entity, Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(outstanding_gate_absent) :-
    query_answers(outstanding, gate_absent, Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(input_problems_for_every_query) :-
    query_answers(required, duplicate_gate_key, RequiredAnswers),
    query_answers(complete, gate_given_unsure, CompleteAnswers),
    query_answers(outstanding, unknown_key_given, OutstandingAnswers),
    RequiredAnswers == [input_problems([duplicate_key(financial_entity_is_article_16_1_entity)]) - []],
    CompleteAnswers == [input_problems([wrong_type(financial_entity_is_article_16_1_entity)]) - []],
    OutstandingAnswers == [input_problems([unknown_key(turnover_band)]) - []].
test(not_an_attribute_list_for_every_query) :-
    query_answers(required, not_an_attribute_list, RequiredAnswers),
    query_answers(complete, not_an_attribute_list, CompleteAnswers),
    query_answers(outstanding, not_an_attribute_list, OutstandingAnswers),
    RequiredAnswers == [input_problems([wrong_type(profile)]) - []],
    CompleteAnswers == [input_problems([wrong_type(profile)]) - []],
    OutstandingAnswers == [input_problems([wrong_type(profile)]) - []].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, required_gives_every_duty_in_duty_order, required_reads_no_judgement, required_gate_true, required_gate_absent, complete_when_every_duty_is_performed, incomplete_when_one_duty_fails, incomplete_decides_before_an_unsure_judgement, complete_gate_true, complete_gate_absent, complete_asks_an_absent_key_before_an_unsure_one, complete_refers_the_unsure_judgement, none_outstanding_when_every_duty_is_performed, outstanding_cites_the_point_key_only, outstanding_article_21_duties_cite_the_article_once, outstanding_refers_despite_a_false_duty, outstanding_asks_an_absent_key_before_an_unsure_one, outstanding_gate_true, outstanding_gate_absent, input_problems_for_every_query, not_an_attribute_list_for_every_query]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
