% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_designation_queries, [dora_ctpp_designation_profile_keys/1, dora_ctpp_designation_what_if/4]).
:- use_module(m__eu_dora_ctpp_designation_kernel, [dora_ctpp_designation_input_problems/2]).
:- use_module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [ctpp_designation_criteria_status/3, dora_ctpp_designation_checklist/2]).
:- use_module(m__eu_dora_ctpp_designation_fixtures, [dora_ctpp_designation_profile_for/2]).

item_cited(item(_Identifier, _Status, cite(_Citation))).

item_met(item(_Identifier, met, _Citation)).

test(profile_keys_are_the_contract_keys) :-
    dora_ctpp_designation_profile_keys(ProfileKeys),
    ProfileKeys == [dora_entity_type, provider_subject_to_article_127_2_tfeu_oversight_framework, provider_is_ict_intra_group_service_provider, provider_provides_ict_services_solely_in_one_member_state, financial_entities_served_are_active_only_in_that_member_state, systemic_impact_figures, g_sii_served_count, o_sii_scores_of_o_siis_served, systemic_infrastructure_entities_served_count, systemic_other_entities_served_count, substitutability_figures, total_assets_of_users_within_eba_responsibility, total_assets_of_users_within_eiopa_responsibility, total_assets_of_users_within_esma_responsibility, provider_designated_as_critical, provider_is_part_of_a_group, provider_established_in_third_country].
test(the_re_exported_input_check_accepts_a_good_profile) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    findall(Problems, dora_ctpp_designation_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(the_re_exported_input_check_names_an_unknown_key) :-
    dora_ctpp_designation_profile_for(unknown_key_given, Profile),
    dora_ctpp_designation_input_problems(Profile, Problems),
    Problems == [unknown_key(annual_turnover)].
test(eligibility_verdict_with_citations) :-
    dora_ctpp_designation_profile_for(intra_group_provider, Profile),
    findall(Result - Citations, ctpp_designation_criteria_status(Profile, Result, Citations), Answers),
    Answers == [designation_not_applicable(ict_intra_group_service_provider) - [cite(eu_reg_2022_2554_art_31_8), cite(eu_reg_2022_2554_art_31_8_iii)]].
test(justification_every_item_is_cited) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    dora_ctpp_designation_checklist(Profile, Items),
    length(Items, 8),
    maplist(item_cited, Items).
test(justification_every_item_of_a_fulfilling_provider_is_met) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    dora_ctpp_designation_checklist(Profile, Items),
    maplist(item_met, Items).
test(justification_a_financial_entity_fails_the_type_item) :-
    dora_ctpp_designation_profile_for(financial_entity_provider, Profile),
    dora_ctpp_designation_checklist(Profile, [FirstItem|_OtherItems]),
    FirstItem == item(provider_type, unmet(financial_entity), cite(eu_reg_2022_2554_art_31_8_i)).
test(justification_a_badly_formed_profile_gives_one_cited_item) :-
    dora_ctpp_designation_profile_for(float_count_given, Profile),
    dora_ctpp_designation_checklist(Profile, Items),
    Items = [item(input_check, unmet(input_problems([wrong_type(g_sii_served_count)])), cite(_Citation))].
test(what_if_no_global_institution_and_no_other_institution) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    findall(Status, dora_ctpp_designation_what_if(Profile, g_sii_served_count, 0, Status), Statuses),
    Statuses == [step_1_sub_criteria_not_fulfilled].
test(what_if_the_provider_were_a_credit_institution) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    dora_ctpp_designation_what_if(Profile, dora_entity_type, credit_institution, Status),
    Status == designation_not_applicable.
test(what_if_the_floor_score_were_one_higher) :-
    dora_ctpp_designation_profile_for(other_systemically_important_score_at_floor, Profile),
    dora_ctpp_designation_what_if(Profile, o_sii_scores_of_o_siis_served, [3001], Status),
    Status == step_1_sub_criteria_fulfilled.
test(what_if_a_float_is_given_the_profile_is_refused) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    dora_ctpp_designation_what_if(Profile, g_sii_served_count, 1.0, Status),
    Status == input_problems.
test(what_if_replaces_a_duplicated_key_once) :-
    dora_ctpp_designation_profile_for(duplicate_key_given, Profile),
    dora_ctpp_designation_what_if(Profile, g_sii_served_count, 1, Status),
    Status == step_1_sub_criteria_fulfilled.
test(what_if_on_an_absent_key_adds_it) :-
    dora_ctpp_designation_profile_for(entity_type_missing, Profile),
    dora_ctpp_designation_what_if(Profile, dora_entity_type, none_of_the_listed_types, Status),
    Status == not_an_ict_third_party_service_provider.

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_accepts_a_good_profile, the_re_exported_input_check_names_an_unknown_key, eligibility_verdict_with_citations, justification_every_item_is_cited, justification_every_item_of_a_fulfilling_provider_is_met, justification_a_financial_entity_fails_the_type_item, justification_a_badly_formed_profile_gives_one_cited_item, what_if_no_global_institution_and_no_other_institution, what_if_the_provider_were_a_credit_institution, what_if_the_floor_score_were_one_higher, what_if_a_float_is_given_the_profile_is_refused, what_if_replaces_a_duplicated_key_once, what_if_on_an_absent_key_adds_it]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
