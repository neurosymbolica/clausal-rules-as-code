% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_queries, [powers_and_confidentiality_profile_keys/1, powers_and_confidentiality_what_if/4, powers_and_confidentiality_obligation/2, powers_and_confidentiality_application_date/3, powers_and_confidentiality_provision/2, not_applicable_on_date/0, meets_article_76_4/0]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [confidentiality_duty/4, powers_and_confidentiality_status/2, powers_and_confidentiality_checklist/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_profile_for/2]).

documentation_request(query(provider_material_access, Profile, item(documentation_and_data_sets), date(2027, 12, 2))) :-
    powers_and_confidentiality_profile_for(material_documentation_on_classification_day, Profile).

test(profile_keys_are_the_contract_keys) :-
    powers_and_confidentiality_profile_keys(ProfileKeys),
    ProfileKeys == [union_institution_status, supervised_operator_is_the_provider_or_in_the_providers_undertaking, based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, part_of_a_designated_very_large_online_platform_or_search_engine, high_risk_classification, annex_iii_area, annex_i_product, provider_category, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, in_direct_connection_with_the_provision_of_financial_services, member_state_designated_another_authority_under_article_74_3, member_state_identified_another_authority_under_article_74_7, access_necessary_to_fulfil_the_tasks, reasoned_request_for_source_code_made, source_code_access_necessary_to_assess_conformity, verification_on_data_and_documentation_exhausted_or_insufficient, body_supervises_or_enforces_union_law_protecting_fundamental_rights, information_created_or_maintained_under_this_regulation, access_necessary_for_the_mandate_within_the_jurisdiction, reasoned_request_for_testing_made, documentation_insufficient_to_ascertain_an_infringement, informed_of_a_serious_incident, grounds_that_the_testing_conditions_are_not_met, decision_indicates_the_grounds, decision_indicates_how_to_challenge_it, involved_in_the_application_of_this_regulation, obtained_in_carrying_out_its_tasks_and_activities, exchanged_on_a_confidential_basis_between_competent_authorities, used_by_law_enforcement_border_control_immigration_or_asylum_authorities, disclosure_would_jeopardise_public_and_national_security_interests].
test(the_re_exported_input_check_answers) :-
    powers_and_confidentiality_input_problems([attribute(an_unlisted_key, 1)], [unknown_key(an_unlisted_key)]).
test(status_of_a_documentation_request) :-
    documentation_request(Request),
    powers_and_confidentiality_status(Request, full_access_to_be_granted_by_the_provider).
test(the_checklist_carries_the_provision) :-
    documentation_request(Request),
    powers_and_confidentiality_checklist(Request, [item(provider_material_access, full_access_to_be_granted_by_the_provider, [cite(eu_reg_2024_1689_art_74_12)])]).
test(what_if_access_is_not_necessary) :-
    documentation_request(Request),
    powers_and_confidentiality_what_if(Request, access_necessary_to_fulfil_the_tasks, false, powers_and_confidentiality_verdict(no_access_right_under_article_74_12, [cite(eu_reg_2024_1689_art_74_12)])).
test(what_if_access_is_unsure_goes_to_a_lawyer) :-
    documentation_request(Request),
    powers_and_confidentiality_what_if(Request, access_necessary_to_fulfil_the_tasks, unsure, powers_and_confidentiality_verdict(Status, [])),
    Status == needs_legal_review(open_textured(access_necessary_to_fulfil_the_tasks, cite(eu_reg_2024_1689_art_74_12)), [inputs_relied_on([access_necessary_to_fulfil_the_tasks - unsure, source_code_access_necessary_to_assess_conformity - true, verification_on_data_and_documentation_exhausted_or_insufficient - true])]).
test(what_if_the_system_is_not_high_risk) :-
    documentation_request(Request),
    powers_and_confidentiality_what_if(Request, high_risk_classification, not_high_risk, powers_and_confidentiality_verdict(not_a_high_risk_ai_system, _)).
test(the_provider_must_grant_full_access) :-
    documentation_request(Request),
    powers_and_confidentiality_obligation(Request, obligation(provider, grant_full_access_to_documentation_and_data_sets, cite(eu_reg_2024_1689_art_74_12))).
test(the_authority_may_suspend_the_testing) :-
    powers_and_confidentiality_profile_for(testing_measure_serious_incident, Profile),
    powers_and_confidentiality_obligation(query(real_world_testing_measure, Profile, none, date(2026, 8, 2)), permission(market_surveillance_authority, suspend_terminate_or_require_modification, cite(eu_reg_2024_1689_art_76_3))).
test(an_answer_without_a_duty_is_no_obligation) :-
    powers_and_confidentiality_profile_for(confidentiality_not_obtained_in_tasks, Profile),
    powers_and_confidentiality_obligation(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), no_obligation).
test(a_not_final_status_is_passed_through) :-
    powers_and_confidentiality_profile_for(confidentiality_missing_obtained, Profile),
    powers_and_confidentiality_obligation(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), indeterminate([obtained_in_carrying_out_its_tasks_and_activities])).
test(four_application_dates_are_recorded) :-
    findall(Provision, powers_and_confidentiality_application_date(Provision, _, _), Provisions),
    length(Provisions, 4).
test(article_78_applies_on_its_day_and_not_the_day_before) :-
    powers_and_confidentiality_application_date(article_78, date(2025, 8, 2), _),
    powers_and_confidentiality_profile_for(confidentiality_bound_on_application_day, Profile),
    confidentiality_duty(Profile, date(2025, 8, 2), bound_to_respect_confidentiality_under_article_78_1, _),
    confidentiality_duty(Profile, date(2025, 8, 1), not_applicable_on_date, _).
test(the_annex_iii_classification_date_is_point_c_i) :-
    powers_and_confidentiality_application_date(high_risk_classification_under_annex_iii, date(2027, 12, 2), Citations),
    sort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(a_recorded_provision_has_a_label) :-
    powers_and_confidentiality_provision(eu_reg_2024_1689_art_74_12, Label),
    atom(Label).
test(the_result_vocabulary_is_served) :-
    not_applicable_on_date,
    meets_article_76_4.

test(what_if_does_not_keep_the_old_value, fail) :-
    documentation_request(Request),
    powers_and_confidentiality_what_if(Request, access_necessary_to_fulfil_the_tasks, false, powers_and_confidentiality_verdict(full_access_to_be_granted_by_the_provider, _)).
test(an_unrecorded_provision_has_no_label, fail) :-
    powers_and_confidentiality_provision(eu_reg_2024_1689_art_999, _).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_answers, status_of_a_documentation_request, the_checklist_carries_the_provision, what_if_access_is_not_necessary, what_if_access_is_unsure_goes_to_a_lawyer, what_if_the_system_is_not_high_risk, the_provider_must_grant_full_access, the_authority_may_suspend_the_testing, an_answer_without_a_duty_is_no_obligation, a_not_final_status_is_passed_through, four_application_dates_are_recorded, article_78_applies_on_its_day_and_not_the_day_before, the_annex_iii_classification_date_is_point_c_i, a_recorded_provision_has_a_label, the_result_vocabulary_is_served]).
cp_test_fail_names([what_if_does_not_keep_the_old_value, an_unrecorded_provision_has_no_label]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
