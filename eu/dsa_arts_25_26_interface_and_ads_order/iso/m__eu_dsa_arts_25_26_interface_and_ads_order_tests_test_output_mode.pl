% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_dsa_arts_25_26_interface_and_ads_order, [decide_dsa_arts_25_26_interface_and_ads_order/2, dsa_arts_25_26_interface_and_ads_order_status/2, section_3_application_status/4, art_25_interface_design_status/4, art_26_1_advertisement_transparency_status/4, art_26_2_commercial_communications_status/4, art_26_3_profiling_advertising_status/4]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_fixtures, [dsa_arts_25_26_interface_and_ads_order_profile_for/2]).

expected_facade_status(large_platform_all_duties_met, compliant).
expected_facade_status(deceptive_interface_not_covered, not_compliant).
expected_facade_status(deceptive_interface_covered_by_other_instruments, compliant).
expected_facade_status(advertisement_payer_differs_unidentified, not_compliant).
expected_facade_status(advertisement_payer_differs_identified, compliant).
expected_facade_status(no_declaration_functionality, not_compliant).
expected_facade_status(declaration_functionality_provided, compliant).
expected_facade_status(declared_content_unidentifiable, not_compliant).
expected_facade_status(declared_content_identifiable, compliant).
expected_facade_status(sensitive_profiling_advertisement, not_compliant).
expected_facade_status(profiling_without_special_categories, compliant).
expected_facade_status(micro_enterprise_not_designated, not_applicable).
expected_facade_status(micro_enterprise_designated, compliant).
expected_facade_status(micro_enterprise_designation_absent, unresolved).
expected_facade_status(within_twelve_months_after_losing_status_not_designated, not_applicable).
expected_facade_status(past_twelve_months_after_losing_status_not_designated, compliant).
expected_facade_status(interface_judgement_unsure, unresolved).
expected_facade_status(interface_judgement_settled, compliant).
expected_facade_status(enterprise_status_missing, unresolved).
expected_facade_status(enterprise_status_stated, compliant).
expected_facade_status(malformed_value, unresolved).
expected_facade_status(well_formed_value, compliant).

subject_status(Subject, Status) :-
    expected_facade_status(Subject, _),
    dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile),
    dsa_arts_25_26_interface_and_ads_order_status(Profile, Status).

answers(Subject, Query, Answers) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile),
    findall(Result - Basis - Citations, call(Query, Profile, Result, Basis, Citations), Answers).

same_set(Left, Right) :-
    clausal_msort(Left, Sorted),
    clausal_msort(Right, Sorted).

test(the_baseline_profile_yields_exactly_one_status) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    findall(Status, dsa_arts_25_26_interface_and_ads_order_status(Profile, Status), Statuses),
    Statuses == [compliant].
test(every_subject_gets_its_expected_facade_status) :-
    findall(Subject - Status, subject_status(Subject, Status), Observed),
    findall(Subject - Status, expected_facade_status(Subject, Status), Expected),
    Observed == Expected.
test(the_verdict_carries_the_union_of_the_citations) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    decide_dsa_arts_25_26_interface_and_ads_order(Profile, dsa_arts_25_26_interface_and_ads_order_verdict(compliant, Citations)),
    same_set(Citations, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_25_1), cite(eu_reg_2022_2065_art_25_2), cite(eu_reg_2022_2065_art_26_1), cite(eu_reg_2022_2065_art_26_1_a), cite(eu_reg_2022_2065_art_26_1_b), cite(eu_reg_2022_2065_art_26_1_c), cite(eu_reg_2022_2065_art_26_1_d), cite(eu_reg_2022_2065_art_26_2), cite(eu_reg_2022_2065_art_26_3)]).
test(input_problems_give_a_verdict_without_citations) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(malformed_value, Profile),
    findall(Verdict, decide_dsa_arts_25_26_interface_and_ads_order(Profile, Verdict), Verdicts),
    Verdicts == [dsa_arts_25_26_interface_and_ads_order_verdict(unresolved, [])].
test(baseline_section_3_answer) :-
    answers(large_platform_all_duties_met, section_3_application_status, [Result - Basis - Citations]),
    Result == section_3_applies,
    Basis == [],
    same_set(Citations, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).
test(baseline_article_25_answer) :-
    answers(large_platform_all_duties_met, art_25_interface_design_status, [Result - Basis - Citations]),
    Result == art_25_1_interface_design_not_prohibited,
    Basis == [],
    same_set(Citations, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_25_1), cite(eu_reg_2022_2065_art_25_2)]).
test(baseline_article_26_1_answer) :-
    answers(large_platform_all_duties_met, art_26_1_advertisement_transparency_status, [Result - Basis - Citations]),
    Result == art_26_1_transparency_compliant,
    Basis == [],
    same_set(Citations, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_1), cite(eu_reg_2022_2065_art_26_1_a), cite(eu_reg_2022_2065_art_26_1_b), cite(eu_reg_2022_2065_art_26_1_c), cite(eu_reg_2022_2065_art_26_1_d)]).
test(baseline_article_26_2_answer) :-
    answers(large_platform_all_duties_met, art_26_2_commercial_communications_status, [Result - Basis - Citations]),
    Result == art_26_2_declaration_duties_compliant,
    Basis == [],
    same_set(Citations, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_2)]).
test(baseline_article_26_3_answer) :-
    answers(large_platform_all_duties_met, art_26_3_profiling_advertising_status, [Result - Basis - Citations]),
    Result == art_26_3_presentation_not_prohibited,
    Basis == [],
    same_set(Citations, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_3)]).
test(section_3_not_applicable_copies_the_statement_into_basis) :-
    answers(micro_enterprise_not_designated, section_3_application_status, Answers),
    Answers == [section_3_not_applicable - [outside_fact(designated_as_very_large_online_platform, attested(false, attestation(host_operator, attestation_time, commission_designation_list_checked, none)))] - [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]].
test(the_obligations_of_an_excluded_provider_are_not_required) :-
    answers(micro_enterprise_not_designated, art_26_1_advertisement_transparency_status, [First - [] - _]),
    answers(micro_enterprise_not_designated, art_26_2_commercial_communications_status, [Second - [] - _]),
    answers(micro_enterprise_not_designated, art_26_3_profiling_advertising_status, [Third - [] - _]),
    First == art_26_1_transparency_not_required,
    Second == art_26_2_declaration_duties_not_required,
    Third == art_26_3_presentation_not_prohibited.
test(a_missing_designation_is_referred_with_the_item_judgements) :-
    answers(micro_enterprise_designation_absent, art_26_1_advertisement_transparency_status, Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([recipients_can_identify_that_information_is_advertisement - true, recipients_can_identify_person_on_whose_behalf_advertisement_is_presented - true, recipients_can_access_meaningful_information_on_main_parameters - true, designated_as_very_large_online_platform - absent])]) - [] - []].
test(a_missing_designation_for_declaration_duties_has_only_the_outside_fact_pair) :-
    answers(micro_enterprise_designation_absent, art_26_2_commercial_communications_status, Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([designated_as_very_large_online_platform - absent])]) - [] - []].
test(missing_enterprise_status_names_the_first_key) :-
    answers(enterprise_status_missing, section_3_application_status, Answers),
    Answers == [indeterminate([provider_qualifies_as_micro_or_small_enterprise]) - [] - []].
test(an_unsure_interface_judgement_goes_to_a_lawyer) :-
    answers(interface_judgement_unsure, art_25_interface_design_status, Answers),
    Answers == [needs_legal_review(open_textured(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, cite(eu_reg_2022_2065_art_25_1)), [inputs_relied_on([interface_deceives_manipulates_or_impairs_free_and_informed_decisions - unsure, practice_covered_by_directive_2005_29_or_regulation_2016_679 - false])]) - [] - []].
test(the_second_missing_enterprise_key_is_named_once_the_first_is_given) :-
    findall(Result, section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, false)], Result, _, _), Results),
    Results == [indeterminate([provider_within_12_months_after_losing_micro_or_small_status])].

cp_test_names([the_baseline_profile_yields_exactly_one_status, every_subject_gets_its_expected_facade_status, the_verdict_carries_the_union_of_the_citations, input_problems_give_a_verdict_without_citations, baseline_section_3_answer, baseline_article_25_answer, baseline_article_26_1_answer, baseline_article_26_2_answer, baseline_article_26_3_answer, section_3_not_applicable_copies_the_statement_into_basis, the_obligations_of_an_excluded_provider_are_not_required, a_missing_designation_is_referred_with_the_item_judgements, a_missing_designation_for_declaration_duties_has_only_the_outside_fact_pair, missing_enterprise_status_names_the_first_key, an_unsure_interface_judgement_goes_to_a_lawyer, the_second_missing_enterprise_key_is_named_once_the_first_is_given]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
