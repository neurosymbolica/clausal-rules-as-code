% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_dora_tlpt_identification_and_organisation, [tlpt_identification_status/3, tlpt_organisation_duties_required/3, tlpt_organisation_duties_complete/3, tlpt_organisation_duties_outstanding/3, tlpt_provider_selection_status/3, tlpt_authority_reference/3, dora_tlpt_identification_and_organisation_status/2, dora_tlpt_identification_and_organisation_status_values/1]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_kernel, [dora_tlpt_identification_and_organisation_input_problems/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_fixtures, [dora_tlpt_identification_and_organisation_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_tlpt_identification_and_organisation_profile_for(todo_baseline_subject, Profile),
    findall(Status, dora_tlpt_identification_and_organisation_status(Profile, Status), [BaselineStatus]),
    dora_tlpt_identification_and_organisation_status(Profile, BaselineStatus).
test(identification_holds_with_verdict_and_citations_bound) :-
    dora_tlpt_identification_and_organisation_profile_for(credit_institution_systemic, Profile),
    tlpt_identification_status(Profile, shall_be_required_to_perform_tlpt(point_a), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_a)]).
test(required_holds_with_the_pooled_list_bound) :-
    dora_tlpt_identification_and_organisation_profile_for(pooled_test_designated_entity_all_performed, Profile),
    tlpt_organisation_duties_required(Profile, required([control_team_lead_appointment, need_to_know_access_limitation, consultation_of_test_managers_before_involving_blue_team, detection_information_and_escalation_containment, secrecy_arrangements, information_to_test_managers_on_request, code_name_use, assessment_of_risks_of_testing_live_production_systems, review_of_potential_impacts_throughout_testing, risk_type_access_to_sensitive_information, risk_type_non_compliance_resulting_in_lack_of_attestation, risk_type_crisis_and_incident_escalation, risk_type_active_red_team_phase, risk_type_blue_team_activity, risk_type_incomplete_restoration_of_systems, own_risk_assessment, own_risk_management_measures, assessment_of_risks_of_involving_multiple_financial_entities, management_of_tlpt_risks, restoration_procedures_by_testers_and_threat_intelligence_provider, additional_restoration_procedures_by_testers, prohibited_activities_not_performed, record_of_provider_documentation, following_each_step_of_articles_9_to_15]), _).
test(complete_holds_bound) :-
    dora_tlpt_identification_and_organisation_profile_for(individual_test_all_duties_performed, Profile),
    tlpt_organisation_duties_complete(Profile, complete, _).
test(outstanding_holds_bound) :-
    dora_tlpt_identification_and_organisation_profile_for(joint_test_not_decided_otherwise_step_not_followed, Profile),
    tlpt_organisation_duties_outstanding(Profile, outstanding([following_each_step_of_articles_9_to_15]), [cite(eu_reg_2025_1190_art_8_1)]).
test(selection_holds_bound) :-
    dora_tlpt_identification_and_organisation_profile_for(threat_intelligence_references_below_minimum_with_exception, Profile),
    tlpt_provider_selection_status(Profile, contracting_permitted_by_exception([selection_point_c]), _).
test(authority_holds_bound) :-
    dora_tlpt_identification_and_organisation_profile_for(pooled_test_designated_entity_all_performed, Profile),
    tlpt_authority_reference(Profile, lead_tlpt_authority, [cite(eu_reg_2025_1190_art_8_2)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_tlpt_identification_and_organisation_input_problems(_, [wrong_type(profile)]).
test(an_atom_profile_is_not_an_attribute_list) :-
    dora_tlpt_identification_and_organisation_input_problems(profile, [wrong_type(profile)]).
test(a_list_with_a_foreign_element_is_not_an_attribute_list) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(tlpt_form, individual), stray], [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(tlpt_form, individual)|_], [wrong_type(profile)]).
test(the_empty_profile_has_no_problem) :-
    dora_tlpt_identification_and_organisation_input_problems([], []).
test(an_unbound_key_is_named_as_given) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == UnboundKey.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(SharedKey, true), attribute(SharedKey, false)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == SharedKey.
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(an_integer_key_and_a_float_key_are_two_keys) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(7, first), attribute(7.0, second)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(an_unknown_key_value_is_not_checked) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(financial_entity_is_microenterprise, _)], [unknown_key(financial_entity_is_microenterprise)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(tlpt_form, _)], [wrong_type(tlpt_form)]).
test(unsure_is_wrong_type_for_a_crisp_key) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(external_testers_used, unsure)], [wrong_type(external_testers_used)]).
test(unsure_is_allowed_for_a_judgement_key) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(control_team_lead_appointed, unsure)], []).
test(a_float_count_is_wrong_type) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(threat_intelligence_provider_references_number, 5.0)], [wrong_type(threat_intelligence_provider_references_number)]).
test(a_negative_figure_is_wrong_type) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(total_assets_eur, -1)], [wrong_type(total_assets_eur)]).
test(a_zero_figure_is_allowed) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(member_state_insurance_sector_total_assets_eur, 0)], []).
test(an_atom_outside_the_type_set_is_wrong_type) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(dora_entity_type, bank)], [wrong_type(dora_entity_type)]).
test(problems_come_in_the_order_the_check_fixes) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(unrelated_key, 1), attribute(tlpt_form, maybe), attribute(dora_entity_type, bank), attribute(external_testers_used, true), attribute(external_testers_used, unsure), attribute(unrelated_key, 2)], Problems),
    Problems == [wrong_type(dora_entity_type), wrong_type(tlpt_form), duplicate_key(external_testers_used), unknown_key(unrelated_key)].
test(a_duplicate_key_is_never_also_wrong_type) :-
    dora_tlpt_identification_and_organisation_input_problems([attribute(tlpt_form, maybe), attribute(tlpt_form, other)], [duplicate_key(tlpt_form)]).
test(every_query_refuses_a_profile_with_problems_first) :-
    dora_tlpt_identification_and_organisation_profile_for(duplicate_key_profile, Profile),
    tlpt_identification_status(Profile, input_problems([duplicate_key(tlpt_form)]), []),
    tlpt_organisation_duties_required(Profile, input_problems([duplicate_key(tlpt_form)]), []),
    tlpt_organisation_duties_complete(Profile, input_problems([duplicate_key(tlpt_form)]), []),
    tlpt_organisation_duties_outstanding(Profile, input_problems([duplicate_key(tlpt_form)]), []),
    tlpt_provider_selection_status(Profile, input_problems([duplicate_key(tlpt_form)]), []),
    tlpt_authority_reference(Profile, input_problems([duplicate_key(tlpt_form)]), []).
test(a_present_selection_key_is_checked_in_identification_too) :-
    tlpt_identification_status([attribute(dora_entity_type, central_counterparty), attribute(external_testers_references_number, 1.5)], input_problems([wrong_type(external_testers_references_number)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    dora_tlpt_identification_and_organisation_profile_for(todo_baseline_subject, Profile),
    findall(Status, dora_tlpt_identification_and_organisation_status(Profile, Status), [BaselineStatus]),
    dora_tlpt_identification_and_organisation_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    dora_tlpt_identification_and_organisation_status(Profile, Other).
test(identification_rejects_a_wrong_bound_verdict, fail) :-
    dora_tlpt_identification_and_organisation_profile_for(credit_institution_systemic, Profile),
    tlpt_identification_status(Profile, left_to_assessment_under_article_2_1, _).
test(identification_rejects_a_wrong_bound_point, fail) :-
    dora_tlpt_identification_and_organisation_profile_for(credit_institution_systemic, Profile),
    tlpt_identification_status(Profile, shall_be_required_to_perform_tlpt(point_b), _).
test(complete_rejects_incomplete_bound, fail) :-
    dora_tlpt_identification_and_organisation_profile_for(individual_test_all_duties_performed, Profile),
    tlpt_organisation_duties_complete(Profile, incomplete, _).

cp_test_names([status_holds_with_the_verdict_bound, identification_holds_with_verdict_and_citations_bound, required_holds_with_the_pooled_list_bound, complete_holds_bound, outstanding_holds_bound, selection_holds_bound, authority_holds_bound, an_unbound_profile_is_not_an_attribute_list, an_atom_profile_is_not_an_attribute_list, a_list_with_a_foreign_element_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, the_empty_profile_has_no_problem, an_unbound_key_is_named_as_given, the_same_unbound_key_twice_is_one_unknown_key, two_distinct_unbound_keys_are_two_unknown_keys, an_integer_key_and_a_float_key_are_two_keys, an_unknown_key_value_is_not_checked, an_unbound_value_of_a_contract_key_is_wrong_type, unsure_is_wrong_type_for_a_crisp_key, unsure_is_allowed_for_a_judgement_key, a_float_count_is_wrong_type, a_negative_figure_is_wrong_type, a_zero_figure_is_allowed, an_atom_outside_the_type_set_is_wrong_type, problems_come_in_the_order_the_check_fixes, a_duplicate_key_is_never_also_wrong_type, every_query_refuses_a_profile_with_problems_first, a_present_selection_key_is_checked_in_identification_too]).
cp_test_fail_names([every_other_bound_status_is_rejected, identification_rejects_a_wrong_bound_verdict, identification_rejects_a_wrong_bound_point, complete_rejects_incomplete_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
