% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_queries, [dsa_arts_25_26_interface_and_ads_order_profile_keys/1, dsa_arts_25_26_interface_and_ads_order_what_if/4]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_kernel, [dsa_arts_25_26_interface_and_ads_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_dsa_arts_25_26_interface_and_ads_order, [dsa_arts_25_26_interface_and_ads_order_status/2, dsa_arts_25_26_interface_and_ads_order_checklist/2, dsa_arts_25_26_interface_and_ads_order_decision_resolvable/1]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_fixtures, [dsa_arts_25_26_interface_and_ads_order_profile_for/2, dsa_arts_25_26_interface_and_ads_order_assess/2]).

test(profile_keys_are_the_contract_keys) :-
    dsa_arts_25_26_interface_and_ads_order_profile_keys(ProfileKeys),
    ProfileKeys == [advertisements_presented_to_recipient_on_interface, interface_deceives_manipulates_or_impairs_free_and_informed_decisions, practice_covered_by_directive_2005_29_or_regulation_2016_679, recipients_can_identify_that_information_is_advertisement, recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, recipients_can_access_meaningful_information_on_main_parameters, person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, recipients_can_identify_person_who_paid_for_advertisement, advertisements_based_on_profiling_using_special_categories_of_personal_data, commercial_communications_declaration_functionality_provided, recipient_declared_content_contains_commercial_communications, other_recipients_can_identify_declared_commercial_communications, provider_qualifies_as_micro_or_small_enterprise, provider_within_12_months_after_losing_micro_or_small_status, designated_as_very_large_online_platform].
test(the_re_exported_input_check_accepts_the_baseline) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, []).
test(the_re_exported_input_check_names_a_malformed_value) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(malformed_value, Profile),
    dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, [wrong_type(advertisements_presented_to_recipient_on_interface)]).
test(status_eligibility_query_answers_once) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(no_declaration_functionality, Profile),
    findall(Status, dsa_arts_25_26_interface_and_ads_order_status(Profile, Status), Statuses),
    Statuses == [not_compliant].
test(the_decision_is_resolvable_for_every_shape) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(malformed_value, Profile),
    dsa_arts_25_26_interface_and_ads_order_decision_resolvable(Profile).
test(assess_wraps_the_verdict) :-
    dsa_arts_25_26_interface_and_ads_order_assess(micro_enterprise_not_designated, dsa_arts_25_26_interface_and_ads_order_verdict(not_applicable, [_|_])).
test(the_checklist_has_one_row_per_question) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_checklist(Profile, Items),
    findall(RowIdentifier - Status, member(item(RowIdentifier, Status, _), Items), RowStatuses),
    RowStatuses == [section_3_application - applicable, article_25_interface_design - met, article_26_1_advertisement_transparency - met, article_26_2_commercial_communications - met, article_26_3_profiling_advertising - met].
test(the_checklist_marks_the_failed_obligation) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(sensitive_profiling_advertisement, Profile),
    dsa_arts_25_26_interface_and_ads_order_checklist(Profile, Items),
    member(item(article_26_3_profiling_advertising, unmet(art_26_3_presentation_prohibited), _), Items).
test(the_checklist_rows_cite_their_provisions) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_checklist(Profile, Items),
    member(item(section_3_application, _, SectionCitations), Items),
    SectionCitations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)],
    member(item(article_26_2_commercial_communications, _, DeclarationCitations), Items),
    DeclarationCitations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_2)].
test(every_checklist_citation_has_the_cite_shape) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_checklist(Profile, [item(_, _, [Citation|_])|_]),
    functor(Citation, cite, 1).
test(what_if_lifting_the_exclusion_brings_the_duties_in) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(micro_enterprise_not_designated, Profile),
    dsa_arts_25_26_interface_and_ads_order_status(Profile, not_applicable),
    dsa_arts_25_26_interface_and_ads_order_what_if(Profile, provider_qualifies_as_micro_or_small_enterprise, false, compliant).
test(what_if_a_deceptive_design_is_not_compliant) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    findall(Status, dsa_arts_25_26_interface_and_ads_order_what_if(Profile, interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true, Status), Statuses),
    Statuses == [not_compliant].
test(what_if_an_unsure_judgement_is_unresolved) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_what_if(Profile, advertisements_based_on_profiling_using_special_categories_of_personal_data, unsure, unresolved).

test(no_checklist_row_is_without_a_citation, fail) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_checklist(Profile, Items),
    member(item(_, _, []), Items).
test(every_checklist_citation_is_a_cite_term, fail) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_checklist(Profile, Items),
    member(item(_, _, Citations), Items),
    member(Citation, Citations),
    functor(Citation, Name, Arity),
    dif(Name - Arity, cite - 1).
test(what_if_does_not_keep_the_old_value, fail) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_what_if(Profile, interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true, compliant).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_accepts_the_baseline, the_re_exported_input_check_names_a_malformed_value, status_eligibility_query_answers_once, the_decision_is_resolvable_for_every_shape, assess_wraps_the_verdict, the_checklist_has_one_row_per_question, the_checklist_marks_the_failed_obligation, the_checklist_rows_cite_their_provisions, every_checklist_citation_has_the_cite_shape, what_if_lifting_the_exclusion_brings_the_duties_in, what_if_a_deceptive_design_is_not_compliant, what_if_an_unsure_judgement_is_unresolved]).
cp_test_fail_names([no_checklist_row_is_without_a_citation, every_checklist_citation_is_a_cite_term, what_if_does_not_keep_the_old_value]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
