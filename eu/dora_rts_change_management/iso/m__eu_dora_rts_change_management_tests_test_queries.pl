% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_change_management_queries, [dora_rts_change_management_profile_keys/1, dora_rts_change_management_what_if/4, dora_rts_change_management_compliance_check/3]).
:- use_module(m__eu_dora_rts_change_management_kernel, [dora_rts_change_management_input_problems/2]).
:- use_module(m__eu_dora_rts_change_management_fixtures, [dora_rts_change_management_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_change_management_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, dora_entity_type, significant_changes_made_to_ict_systems, change_procedures_verify_whether_ict_security_requirements_met, change_procedures_ensure_independence_of_approving_functions, change_roles_described_for_specifying_and_planning, change_roles_described_for_designing_adequate_transition, change_roles_described_for_controlled_testing_and_finalisation, change_roles_described_for_effective_quality_assurance, change_purpose_and_scope_documented_and_communicated, change_implementation_timeline_documented_and_communicated, change_expected_outcomes_documented_and_communicated, change_fall_back_procedures_and_responsibilities_identified, emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards, emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation, change_impact_on_ict_security_measures_identified_and_assessed, ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, clearing_members_clients_and_other_parties_involved_in_testing, users_service_providers_and_other_parties_involved_in_testing].
test(the_input_check_is_served_through_the_query_layer) :-
    dora_rts_change_management_input_problems([attribute(dora_entity_type, unsure)], [wrong_type(dora_entity_type)]).
test(the_input_check_accepts_a_fixture_profile) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    dora_rts_change_management_input_problems(Profile, []).
test(what_if_a_duty_not_performed_is_incomplete) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    dora_rts_change_management_what_if(Profile, change_procedures_ensure_independence_of_approving_functions, false, incomplete).
test(what_if_the_same_value_keeps_complete) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    dora_rts_change_management_what_if(Profile, change_procedures_ensure_independence_of_approving_functions, true, complete).
test(what_if_stating_an_absent_gate_settles_the_answer) :-
    dora_rts_change_management_profile_for(gate_absent, Profile),
    dora_rts_change_management_what_if(Profile, financial_entity_is_article_16_1_entity, false, complete).
test(what_if_the_gate_true_gives_simplified_framework_entity) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    dora_rts_change_management_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_replaces_a_duplicated_key) :-
    dora_rts_change_management_profile_for(duplicate_and_unknown_keys, Profile),
    dora_rts_change_management_what_if(Profile, dora_entity_type, credit_institution, input_problems([unknown_key(entity_size_band)])).
test(what_if_answers_once) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    findall(Status, dora_rts_change_management_what_if(Profile, change_procedures_ensure_independence_of_approving_functions, false, Status), Statuses),
    Statuses == [incomplete].
test(a_complete_entity_is_permitted_to_put_changed_systems_into_operation) :-
    dora_rts_change_management_profile_for(central_counterparty_tested_after_significant_changes, Profile),
    dora_rts_change_management_compliance_check(Profile, put_changed_ict_systems_into_operation, compliance_verdict(put_changed_ict_systems_into_operation, permitted, Citations)),
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)]).
test(an_untested_depository_is_forbidden) :-
    dora_rts_change_management_profile_for(central_securities_depository_testing_not_performed, Profile),
    dora_rts_change_management_compliance_check(Profile, put_changed_ict_systems_into_operation, compliance_verdict(put_changed_ict_systems_into_operation, forbidden, _)).
test(an_article_16_1_entity_is_permitted_with_the_dora_citation) :-
    dora_rts_change_management_profile_for(article_16_1_entity, Profile),
    dora_rts_change_management_compliance_check(Profile, rely_on_ict_change_management_procedures, compliance_verdict(rely_on_ict_change_management_procedures, permitted, [cite(eu_reg_2022_2554_art_16_1)])).
test(an_unsure_judgement_leaves_the_action_for_a_lawyer) :-
    dora_rts_change_management_profile_for(quality_assurance_unsure, Profile),
    dora_rts_change_management_compliance_check(Profile, rely_on_ict_change_management_procedures, compliance_verdict(rely_on_ict_change_management_procedures, undetermined(needs_legal_review(open_textured(change_roles_described_for_effective_quality_assurance, cite(eu_reg_2024_1774_art_17_1)), _)), [])).
test(a_refused_profile_leaves_the_action_undetermined) :-
    dora_rts_change_management_profile_for(not_an_attribute_list, Profile),
    dora_rts_change_management_compliance_check(Profile, rely_on_ict_change_management_procedures, compliance_verdict(rely_on_ict_change_management_procedures, undetermined(input_problems([wrong_type(profile)])), [])).
test(each_proposed_action_gets_exactly_one_verdict) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    findall(Action - Modality, dora_rts_change_management_compliance_check(Profile, Action, compliance_verdict(Action, Modality, _)), Verdicts),
    clausal_msort(Verdicts, Sorted),
    Sorted == [put_changed_ict_systems_into_operation - permitted, rely_on_ict_change_management_procedures - permitted].

test(what_if_a_duty_not_performed_is_not_complete, fail) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    dora_rts_change_management_what_if(Profile, change_procedures_ensure_independence_of_approving_functions, false, complete).
test(what_if_never_answers_for_a_term_that_is_not_a_list, fail) :-
    dora_rts_change_management_what_if(not_a_profile, financial_entity_is_article_16_1_entity, true, _).
test(an_untested_depository_is_not_permitted, fail) :-
    dora_rts_change_management_profile_for(central_securities_depository_testing_not_performed, Profile),
    dora_rts_change_management_compliance_check(Profile, put_changed_ict_systems_into_operation, compliance_verdict(_, permitted, _)).

cp_test_names([profile_keys_are_the_contract_keys, the_input_check_is_served_through_the_query_layer, the_input_check_accepts_a_fixture_profile, what_if_a_duty_not_performed_is_incomplete, what_if_the_same_value_keeps_complete, what_if_stating_an_absent_gate_settles_the_answer, what_if_the_gate_true_gives_simplified_framework_entity, what_if_replaces_a_duplicated_key, what_if_answers_once, a_complete_entity_is_permitted_to_put_changed_systems_into_operation, an_untested_depository_is_forbidden, an_article_16_1_entity_is_permitted_with_the_dora_citation, an_unsure_judgement_leaves_the_action_for_a_lawyer, a_refused_profile_leaves_the_action_undetermined, each_proposed_action_gets_exactly_one_verdict]).
cp_test_fail_names([what_if_a_duty_not_performed_is_not_complete, what_if_never_answers_for_a_term_that_is_not_a_list, an_untested_depository_is_not_permitted]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
