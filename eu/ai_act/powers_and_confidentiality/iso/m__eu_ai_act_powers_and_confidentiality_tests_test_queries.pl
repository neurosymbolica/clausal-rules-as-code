% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_queries, [powers_and_confidentiality_profile_keys/1, powers_and_confidentiality_what_if/4, powers_and_confidentiality_obligations/2, powers_and_confidentiality_application_date/3, powers_and_confidentiality_rule/3, not_applicable_on_date/0, meets_article_76_4/0]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [powers_and_confidentiality_status/2, powers_and_confidentiality_checklist/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_profile_for/2]).

is_citation(cite(CitationKey)) :-
    atom(CitationKey).

rule_citation(Citation) :-
    powers_and_confidentiality_rule(_, _, Citation).

test(profile_keys_are_the_contract_keys) :-
    powers_and_confidentiality_profile_keys(ProfileKeys),
    ProfileKeys == [union_institution_status, supervised_operator_is_the_provider_or_in_the_providers_undertaking, based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, part_of_a_designated_very_large_online_platform_or_search_engine, high_risk_classification, annex_iii_area, annex_i_product, provider_category, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, in_direct_connection_with_the_provision_of_financial_services, member_state_designated_another_authority_under_article_74_3, member_state_identified_another_authority_under_article_74_7, access_necessary_to_fulfil_the_tasks, reasoned_request_for_source_code_made, source_code_access_necessary_to_assess_conformity, verification_on_data_and_documentation_exhausted_or_insufficient, body_supervises_or_enforces_union_law_protecting_fundamental_rights, information_created_or_maintained_under_this_regulation, access_necessary_for_the_mandate_within_the_jurisdiction, reasoned_request_for_testing_made, documentation_insufficient_to_ascertain_an_infringement, informed_of_a_serious_incident, grounds_that_the_testing_conditions_are_not_met, decision_indicates_the_grounds, decision_indicates_how_to_challenge_it, involved_in_the_application_of_this_regulation, obtained_in_carrying_out_its_tasks_and_activities, exchanged_on_a_confidential_basis_between_competent_authorities, used_by_law_enforcement_border_control_immigration_or_asylum_authorities, disclosure_would_jeopardise_public_and_national_security_interests].
test(there_are_thirty_profile_keys) :-
    powers_and_confidentiality_profile_keys(ProfileKeys),
    length(ProfileKeys, 30).
test(the_re_exported_input_check_answers) :-
    powers_and_confidentiality_input_problems([attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(what_if_flips_the_confidentiality_duty) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    powers_and_confidentiality_what_if(Request, obtained_in_carrying_out_its_tasks_and_activities, false, Verdict),
    Verdict == powers_and_confidentiality_verdict(not_required, not_bound_by_article_78_1, [], [cite(eu_reg_2024_1689_art_78_1)]).
test(what_if_with_the_same_value_keeps_the_verdict) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    powers_and_confidentiality_what_if(Request, obtained_in_carrying_out_its_tasks_and_activities, true, Verdict),
    Verdict == powers_and_confidentiality_verdict(required, bound_to_respect_confidentiality_under_article_78_1, [], [cite(eu_reg_2024_1689_art_78_1)]).
test(what_if_adds_an_absent_key) :-
    powers_and_confidentiality_what_if(real_world_testing_measure([], date(2026, 9, 1)), informed_of_a_serious_incident, true, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == permitted,
    Result == may_suspend_terminate_or_require_modification,
    Basis == [],
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)], CitationSet).
test(what_if_drops_every_earlier_item_of_the_key) :-
    powers_and_confidentiality_profile_for(duplicate_and_unknown_keys, real_world_testing_measure(Profile, AssessmentDate)),
    powers_and_confidentiality_what_if(real_world_testing_measure(Profile, AssessmentDate), colour, blue, powers_and_confidentiality_verdict(_, Result, _, _)),
    Result == input_problems([duplicate_key(informed_of_a_serious_incident), unknown_key(colour)]),
    powers_and_confidentiality_what_if(real_world_testing_measure([attribute(informed_of_a_serious_incident, true), attribute(informed_of_a_serious_incident, false)], AssessmentDate), informed_of_a_serious_incident, true, powers_and_confidentiality_verdict(_, RepairedResult, _, _)),
    RepairedResult == may_suspend_terminate_or_require_modification.
test(what_if_with_a_wrong_value_is_an_input_problem) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    powers_and_confidentiality_what_if(Request, involved_in_the_application_of_this_regulation, maybe, Verdict),
    Verdict == powers_and_confidentiality_verdict(input_problems, input_problems([wrong_type(involved_in_the_application_of_this_regulation)]), [], []).
test(what_if_supplies_the_platform_statement) :-
    powers_and_confidentiality_profile_for(absent_platform_designation_referred, Request),
    powers_and_confidentiality_what_if(Request, part_of_a_designated_very_large_online_platform_or_search_engine, attested(true, attestation(host_service, recorded_moment, statement_supplied, none)), powers_and_confidentiality_verdict(_, Result, Basis, _)),
    Result == ai_office_exclusively_competent_under_article_75_1_b,
    Basis == [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, attested(true, attestation(host_service, recorded_moment, statement_supplied, none)))].
test(what_if_answers_once) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    findall(Verdict, powers_and_confidentiality_what_if(Request, involved_in_the_application_of_this_regulation, false, Verdict), Verdicts),
    Verdicts = [_].
test(status_of_the_source_code_route) :-
    powers_and_confidentiality_profile_for(source_code_all_conditions, Request),
    powers_and_confidentiality_status(Request, required).
test(checklist_carries_one_cite_per_row) :-
    powers_and_confidentiality_profile_for(source_code_all_conditions, Request),
    powers_and_confidentiality_checklist(Request, Checklist),
    findall(Citation, member(item(source_code_access_to_be_granted, met, Citation), Checklist), Citations),
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)], CitationSet).
test(checklist_of_a_missing_key_names_it) :-
    powers_and_confidentiality_profile_for(missing_operator_key_named_first, Request),
    powers_and_confidentiality_checklist(Request, Checklist),
    Checklist == [item(supervised_operator_is_the_provider_or_in_the_providers_undertaking, unknown([supervised_operator_is_the_provider_or_in_the_providers_undertaking]), cite(eu_reg_2024_1689_art_75_1))].
test(obligation_of_the_provider_to_grant_access) :-
    powers_and_confidentiality_profile_for(documentation_access_necessary, Request),
    powers_and_confidentiality_obligations(Request, Obligations),
    Obligations == [obligation(provider, grant_full_access_to_the_documentation_and_the_training_validation_and_testing_data_sets, cite(eu_reg_2024_1689_art_74_12))].
test(obligations_of_a_decision_stating_neither) :-
    powers_and_confidentiality_profile_for(decision_with_neither, Request),
    powers_and_confidentiality_obligations(Request, Obligations),
    Obligations == [obligation(market_surveillance_authority, indicate_the_grounds_therefor, cite(eu_reg_2024_1689_art_76_4)), obligation(market_surveillance_authority, indicate_how_the_provider_or_prospective_provider_can_challenge_it, cite(eu_reg_2024_1689_art_76_4))].
test(obligation_of_prior_consultation) :-
    powers_and_confidentiality_profile_for(consultation_for_annex_iii_point_7_jeopardising_security, Request),
    powers_and_confidentiality_obligations(Request, Obligations),
    Obligations == [obligation(discloser, consult_the_originating_national_competent_authority_and_the_deployer_before_disclosure, cite(eu_reg_2024_1689_art_78_3))].
test(a_compliant_decision_owes_nothing) :-
    powers_and_confidentiality_profile_for(decision_with_grounds_and_challenge, Request),
    powers_and_confidentiality_obligations(Request, Obligations),
    Obligations == [].
test(a_not_final_answer_owes_nothing) :-
    powers_and_confidentiality_profile_for(missing_operator_key_named_first, Request),
    powers_and_confidentiality_obligations(Request, Obligations),
    Obligations == [].
test(application_dates_of_article_113) :-
    findall(Provision - ApplicationDay, powers_and_confidentiality_application_date(Provision, ApplicationDay, _), Pairs),
    Pairs == [articles_74_to_77 - date(2026, 8, 2), article_75_1_as_amended - date(2026, 8, 2), article_78 - date(2025, 8, 2), annex_iii_high_risk_classification - date(2027, 12, 2), annex_i_high_risk_classification - date(2028, 8, 2)].
test(article_78_date_cites_point_b) :-
    powers_and_confidentiality_application_date(article_78, date(2025, 8, 2), Citation),
    Citation == cite(eu_reg_2024_1689_art_113_b).
test(the_application_date_matches_the_answer_on_that_day) :-
    powers_and_confidentiality_application_date(articles_74_to_77, ApplicationDay, _),
    powers_and_confidentiality_what_if(real_world_testing_measure([], ApplicationDay), informed_of_a_serious_incident, true, powers_and_confidentiality_verdict(permitted, _, _, _)).
test(rule_lookup_confidentiality) :-
    powers_and_confidentiality_rule(confidentiality, Gloss, Citation),
    Gloss = gloss(_),
    Citation == cite(eu_reg_2024_1689_art_78_1).
test(rule_lookup_of_a_definition) :-
    powers_and_confidentiality_rule(definition_of_operator, gloss(_), Citation),
    Citation == cite(eu_reg_2024_1689_art_3_8).
test(every_rule_carries_a_cite) :-
    findall(Citation, rule_citation(Citation), Citations),
    Citations = [_|_],
    maplist(is_citation, Citations).
test(result_atoms_are_exported) :-
    not_applicable_on_date,
    meets_article_76_4.
test(result_constructors_build_and_destructure) :-
    Missing = indeterminate([decision_indicates_the_grounds]),
    Missing = indeterminate([MissingKey]),
    MissingKey == decision_indicates_the_grounds,
    Fact = outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, attested(true, attestation(host_service, recorded_moment, statement_supplied, none))),
    Fact = outside_fact(FactKey, attested(FactValue, _)),
    FactKey == part_of_a_designated_very_large_online_platform_or_search_engine,
    FactValue == true.

test(rule_lookup_of_an_unknown_topic, fail) :-
    powers_and_confidentiality_rule(fishing_quotas, _, _).

cp_test_names([profile_keys_are_the_contract_keys, there_are_thirty_profile_keys, the_re_exported_input_check_answers, what_if_flips_the_confidentiality_duty, what_if_with_the_same_value_keeps_the_verdict, what_if_adds_an_absent_key, what_if_drops_every_earlier_item_of_the_key, what_if_with_a_wrong_value_is_an_input_problem, what_if_supplies_the_platform_statement, what_if_answers_once, status_of_the_source_code_route, checklist_carries_one_cite_per_row, checklist_of_a_missing_key_names_it, obligation_of_the_provider_to_grant_access, obligations_of_a_decision_stating_neither, obligation_of_prior_consultation, a_compliant_decision_owes_nothing, a_not_final_answer_owes_nothing, application_dates_of_article_113, article_78_date_cites_point_b, the_application_date_matches_the_answer_on_that_day, rule_lookup_confidentiality, rule_lookup_of_a_definition, every_rule_carries_a_cite, result_atoms_are_exported, result_constructors_build_and_destructure]).
cp_test_fail_names([rule_lookup_of_an_unknown_topic]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
