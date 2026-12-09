% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [include/3]).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [decide_pipl_cross_border_transfer/2, pipl_cross_border_transfer_status/2, pipl_cross_border_scope/3, transfer_condition/3, localisation_duty/3, notice_and_separate_consent/3, recipient_protection_measures/3, foreign_authority_provision/3, restriction_list_status/3]).
:- use_module(m__cn_pipl_cross_border_transfer_fixtures, [pipl_cross_border_transfer_profile_for/2]).

in_force(Attributes, [attribute(pinned_text_in_force_at_provision, true)|Attributes]).

answers(Query, Attributes, Answers) :-
    in_force(Attributes, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers).

scope_citations([cite(cn_pipl_art_3_p1), cite(cn_pipl_art_3_p2_i1), cite(cn_pipl_art_3_p2_i2), cite(cn_pipl_art_3_p2_i3), cite(cn_pipl_art_73_p1_i1)]).

condition_met_citations([cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2), cite(cn_pipl_art_40_p1)]).

assessment_required_citations([cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_40_p1)]).

no_condition_met_citations([cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2)]).

expected_status(domestic_handler_standard_contract, eligible).
expected_status(domestic_handler_without_route, ineligible).
expected_status(domestic_handler_treaty_route, eligible).
expected_status(infrastructure_operator_without_assessment, ineligible).
expected_status(infrastructure_operator_dispensed, eligible).
expected_status(handler_above_prescribed_quantity_assessed, eligible).
expected_status(offshore_handler_targeting_china, eligible).
expected_status(offshore_handler_not_targeting_china, out_of_scope).
expected_status(offshore_handler_analysing_china, eligible).
expected_status(offshore_handler_unsure_analysis, undetermined).
expected_status(foreign_court_request_unapproved, ineligible).
expected_status(foreign_court_request_approved, eligible).
expected_status(listed_recipient_case, ineligible).
expected_status(consent_not_clearly_separate, undetermined).
expected_status(consent_refused, ineligible).
expected_status(recipient_measures_unsure, undetermined).
expected_status(recipient_measures_not_taken, ineligible).
expected_status(handler_status_unsure, undetermined).
expected_status(not_a_handler, out_of_scope).
expected_status(pinned_text_superseded, pinned_text_not_applicable).
expected_status(empty_profile, undetermined).
expected_status(malformed_profile, input_invalid).

status_matches(Subject - Expected) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    findall(Status, pipl_cross_border_transfer_status(Profile, Status), Statuses),
    Statuses == [Expected].

cited_item(item(_, _, [cite(_)|_])).

test(every_fixture_yields_its_one_expected_status) :-
    findall(Subject - Expected, expected_status(Subject, Expected), Expectations),
    include(status_matches, Expectations, Matched),
    Matched == Expectations.
test(the_verdict_carries_a_cited_checklist_of_seven_items) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    findall(Verdict, decide_pipl_cross_border_transfer(Profile, Verdict), Verdicts),
    Verdicts = [pipl_cross_border_transfer_verdict(eligible, Checklist)],
    length(Checklist, 7),
    maplist(cited_item, Checklist).
test(scope_step_1_names_the_pinned_text) :-
    findall(Result - Citations, pipl_cross_border_scope([], Result, Citations), Answers),
    Answers == [indeterminate([pinned_text_in_force_at_provision]) - []].
test(scope_step_2_pinned_text_false) :-
    findall(Result - Citations, pipl_cross_border_scope([attribute(pinned_text_in_force_at_provision, false), attribute(processing_in_china, true)], Result, Citations), Answers),
    Answers == [pinned_text_not_applicable - []].
test(scope_step_3_not_a_handler) :-
    scope_citations(Citations),
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, false)], Answers),
    Answers == [out_of_scope - Citations].
test(scope_step_4_territorial_test_fails) :-
    scope_citations(Citations),
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, false)], Answers),
    Answers == [out_of_scope - Citations].
test(scope_step_5_names_the_handler_key) :-
    answers(pipl_cross_border_scope, [attribute(processing_in_china, true)], Answers),
    Answers == [indeterminate([decides_purposes_and_means]) - []].
test(scope_step_6_names_the_processing_place) :-
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true)], Answers),
    Answers == [indeterminate([processing_in_china]) - []].
test(scope_step_7_names_the_individuals_in_china) :-
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true), attribute(processing_in_china, false)], Answers),
    Answers == [indeterminate([personal_information_of_individuals_in_china]) - []].
test(scope_step_8_names_the_products_purpose) :-
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, true)], Answers),
    Answers == [indeterminate([offers_products_or_services_to_individuals_in_china]) - []].
test(scope_step_9_names_the_analysis) :-
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, true), attribute(offers_products_or_services_to_individuals_in_china, false)], Answers),
    Answers == [indeterminate([analyses_or_evaluates_individuals_in_china]) - []].
test(scope_step_10_names_the_other_case) :-
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, true), attribute(offers_products_or_services_to_individuals_in_china, false), attribute(analyses_or_evaluates_individuals_in_china, false)], Answers),
    Answers == [indeterminate([other_case_prescribed_by_law]) - []].
test(scope_step_11_unsure_handler_goes_to_a_lawyer) :-
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, unsure), attribute(processing_in_china, true)], Answers),
    Answers == [needs_legal_review(open_textured(decides_purposes_and_means, cite(cn_pipl_art_73_p1_i1)), [inputs_relied_on([decides_purposes_and_means - unsure])]) - []].
test(scope_step_12_unsure_products_purpose_goes_to_a_lawyer) :-
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, true), attribute(offers_products_or_services_to_individuals_in_china, unsure), attribute(analyses_or_evaluates_individuals_in_china, false), attribute(other_case_prescribed_by_law, false)], Answers),
    Answers == [needs_legal_review(open_textured(offers_products_or_services_to_individuals_in_china, cite(cn_pipl_art_3_p2_i1)), [inputs_relied_on([decides_purposes_and_means - true, offers_products_or_services_to_individuals_in_china - unsure, analyses_or_evaluates_individuals_in_china - false])]) - []].
test(scope_step_13_unsure_analysis_goes_to_a_lawyer) :-
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, true), attribute(offers_products_or_services_to_individuals_in_china, false), attribute(analyses_or_evaluates_individuals_in_china, unsure), attribute(other_case_prescribed_by_law, false)], Answers),
    Answers == [needs_legal_review(open_textured(analyses_or_evaluates_individuals_in_china, cite(cn_pipl_art_3_p2_i2)), [inputs_relied_on([decides_purposes_and_means - true, offers_products_or_services_to_individuals_in_china - false, analyses_or_evaluates_individuals_in_china - unsure])]) - []].
test(scope_step_14_processing_in_china) :-
    scope_citations(Citations),
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true), attribute(processing_in_china, true)], Answers),
    Answers == [in_scope - Citations].
test(scope_step_14_other_case_prescribed_by_law) :-
    scope_citations(Citations),
    answers(pipl_cross_border_scope, [attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, true), attribute(other_case_prescribed_by_law, true)], Answers),
    Answers == [in_scope - Citations].
test(transfer_step_3_assessment_passed) :-
    condition_met_citations(Citations),
    answers(transfer_condition, [attribute(security_assessment_passed, true)], Answers),
    Answers == [condition_met - Citations].
test(transfer_step_4_article_40_case_dispensed) :-
    condition_met_citations(Citations),
    answers(transfer_condition, [attribute(security_assessment_passed, false), attribute(collected_or_generated_in_china, true), attribute(reaches_prescribed_quantity, true), attribute(security_assessment_dispensed_with, true)], Answers),
    Answers == [condition_met - Citations].
test(transfer_step_5_treaty_route_outside_article_40) :-
    condition_met_citations(Citations),
    answers(transfer_condition, [attribute(security_assessment_passed, false), attribute(collected_or_generated_in_china, false), attribute(treaty_conditions_followed, true)], Answers),
    Answers == [condition_met - Citations].
test(transfer_step_7_article_40_case_needs_the_assessment) :-
    assessment_required_citations(Citations),
    answers(transfer_condition, [attribute(security_assessment_passed, false), attribute(security_assessment_dispensed_with, false), attribute(collected_or_generated_in_china, true), attribute(critical_information_infrastructure_operator, true), attribute(protection_certification_obtained, true)], Answers),
    Answers == [security_assessment_required - Citations].
test(transfer_step_8_no_condition_met) :-
    no_condition_met_citations(Citations),
    answers(transfer_condition, [attribute(security_assessment_passed, false), attribute(collected_or_generated_in_china, false), attribute(protection_certification_obtained, false), attribute(standard_contract_concluded, false), attribute(other_prescribed_condition_met, false), attribute(treaty_conditions_followed, false)], Answers),
    Answers == [no_condition_met - Citations].
test(transfer_step_9_names_the_assessment) :-
    answers(transfer_condition, [], Answers),
    Answers == [indeterminate([security_assessment_passed]) - []].
test(transfer_step_10_names_the_certification) :-
    answers(transfer_condition, [attribute(security_assessment_passed, false), attribute(collected_or_generated_in_china, false)], Answers),
    Answers == [indeterminate([protection_certification_obtained]) - []].
test(transfer_step_14_names_the_dispensation_when_a_route_is_met) :-
    answers(transfer_condition, [attribute(security_assessment_passed, false), attribute(standard_contract_concluded, true)], Answers),
    Answers == [indeterminate([security_assessment_dispensed_with]) - []].
test(transfer_step_15_names_the_collection) :-
    answers(transfer_condition, [attribute(security_assessment_passed, false)], Answers),
    Answers == [indeterminate([collected_or_generated_in_china]) - []].
test(transfer_step_17_names_the_quantity) :-
    answers(transfer_condition, [attribute(security_assessment_passed, false), attribute(collected_or_generated_in_china, true), attribute(critical_information_infrastructure_operator, false)], Answers),
    Answers == [indeterminate([reaches_prescribed_quantity]) - []].
test(transfer_step_18_names_the_dispensation_in_the_article_40_case) :-
    answers(transfer_condition, [attribute(security_assessment_passed, false), attribute(collected_or_generated_in_china, true), attribute(critical_information_infrastructure_operator, true)], Answers),
    Answers == [indeterminate([security_assessment_dispensed_with]) - []].
test(localisation_step_3_store_in_china) :-
    answers(localisation_duty, [attribute(collected_or_generated_in_china, true), attribute(reaches_prescribed_quantity, true)], Answers),
    Answers == [store_in_china - [cite(cn_pipl_art_40_p1)]].
test(localisation_step_4_not_required) :-
    answers(localisation_duty, [attribute(collected_or_generated_in_china, false)], Answers),
    Answers == [not_required - [cite(cn_pipl_art_40_p1)]].
test(localisation_step_5_names_the_collection) :-
    answers(localisation_duty, [], Answers),
    Answers == [indeterminate([collected_or_generated_in_china]) - []].
test(localisation_step_6_names_the_operator) :-
    answers(localisation_duty, [attribute(collected_or_generated_in_china, true)], Answers),
    Answers == [indeterminate([critical_information_infrastructure_operator]) - []].
test(localisation_step_7_names_the_quantity) :-
    answers(localisation_duty, [attribute(collected_or_generated_in_china, true), attribute(critical_information_infrastructure_operator, false)], Answers),
    Answers == [indeterminate([reaches_prescribed_quantity]) - []].
test(notice_step_3_not_informed) :-
    answers(notice_and_separate_consent, [attribute(individuals_informed_of_transfer_matters, false)], Answers),
    Answers == [requirement_not_met - [cite(cn_pipl_art_39_p1)]].
test(notice_step_5_names_the_notice) :-
    answers(notice_and_separate_consent, [], Answers),
    Answers == [indeterminate([individuals_informed_of_transfer_matters]) - []].
test(notice_step_6_names_the_consent) :-
    answers(notice_and_separate_consent, [attribute(individuals_informed_of_transfer_matters, true)], Answers),
    Answers == [indeterminate([separate_consent_obtained]) - []].
test(notice_step_8_unsure_consent_goes_to_a_lawyer) :-
    answers(notice_and_separate_consent, [attribute(individuals_informed_of_transfer_matters, true), attribute(separate_consent_obtained, unsure)], Answers),
    Answers == [needs_legal_review(open_textured(separate_consent_obtained, cite(cn_pipl_art_39_p1)), [inputs_relied_on([individuals_informed_of_transfer_matters - true, separate_consent_obtained - unsure])]) - []].
test(notice_step_9_requirement_met) :-
    answers(notice_and_separate_consent, [attribute(individuals_informed_of_transfer_matters, true), attribute(separate_consent_obtained, true)], Answers),
    Answers == [requirement_met - [cite(cn_pipl_art_39_p1)]].
test(recipient_step_3_not_taken) :-
    answers(recipient_protection_measures, [attribute(necessary_measures_taken, false)], Answers),
    Answers == [requirement_not_met - [cite(cn_pipl_art_38_p3)]].
test(recipient_step_4_names_the_measures) :-
    answers(recipient_protection_measures, [], Answers),
    Answers == [indeterminate([necessary_measures_taken]) - []].
test(recipient_step_6_taken) :-
    answers(recipient_protection_measures, [attribute(necessary_measures_taken, true)], Answers),
    Answers == [requirement_met - [cite(cn_pipl_art_38_p3)]].
test(foreign_step_4_not_stored_in_china) :-
    answers(foreign_authority_provision, [attribute(recipient_is_foreign_judicial_or_enforcement_body, true), attribute(stored_in_china, false)], Answers),
    Answers == [approval_not_required - [cite(cn_pipl_art_41_p1)]].
test(foreign_step_5_names_the_recipient) :-
    answers(foreign_authority_provision, [], Answers),
    Answers == [indeterminate([recipient_is_foreign_judicial_or_enforcement_body]) - []].
test(foreign_step_6_names_the_storage) :-
    answers(foreign_authority_provision, [attribute(recipient_is_foreign_judicial_or_enforcement_body, true)], Answers),
    Answers == [indeterminate([stored_in_china]) - []].
test(foreign_step_7_names_the_approval) :-
    answers(foreign_authority_provision, [attribute(recipient_is_foreign_judicial_or_enforcement_body, true), attribute(stored_in_china, true)], Answers),
    Answers == [indeterminate([competent_authority_approved]) - []].
test(foreign_step_8_approval_obtained) :-
    answers(foreign_authority_provision, [attribute(recipient_is_foreign_judicial_or_enforcement_body, true), attribute(stored_in_china, true), attribute(competent_authority_approved, true)], Answers),
    Answers == [approval_obtained - [cite(cn_pipl_art_41_p1)]].
test(restriction_step_3_names_the_list) :-
    answers(restriction_list_status, [], Answers),
    Answers == [indeterminate([recipient_on_restriction_list]) - []].
test(restriction_step_5_not_listed) :-
    answers(restriction_list_status, [attribute(recipient_on_restriction_list, false)], Answers),
    Answers == [not_listed - [cite(cn_pipl_art_42_p1)]].

cp_test_names([every_fixture_yields_its_one_expected_status, the_verdict_carries_a_cited_checklist_of_seven_items, scope_step_1_names_the_pinned_text, scope_step_2_pinned_text_false, scope_step_3_not_a_handler, scope_step_4_territorial_test_fails, scope_step_5_names_the_handler_key, scope_step_6_names_the_processing_place, scope_step_7_names_the_individuals_in_china, scope_step_8_names_the_products_purpose, scope_step_9_names_the_analysis, scope_step_10_names_the_other_case, scope_step_11_unsure_handler_goes_to_a_lawyer, scope_step_12_unsure_products_purpose_goes_to_a_lawyer, scope_step_13_unsure_analysis_goes_to_a_lawyer, scope_step_14_processing_in_china, scope_step_14_other_case_prescribed_by_law, transfer_step_3_assessment_passed, transfer_step_4_article_40_case_dispensed, transfer_step_5_treaty_route_outside_article_40, transfer_step_7_article_40_case_needs_the_assessment, transfer_step_8_no_condition_met, transfer_step_9_names_the_assessment, transfer_step_10_names_the_certification, transfer_step_14_names_the_dispensation_when_a_route_is_met, transfer_step_15_names_the_collection, transfer_step_17_names_the_quantity, transfer_step_18_names_the_dispensation_in_the_article_40_case, localisation_step_3_store_in_china, localisation_step_4_not_required, localisation_step_5_names_the_collection, localisation_step_6_names_the_operator, localisation_step_7_names_the_quantity, notice_step_3_not_informed, notice_step_5_names_the_notice, notice_step_6_names_the_consent, notice_step_8_unsure_consent_goes_to_a_lawyer, notice_step_9_requirement_met, recipient_step_3_not_taken, recipient_step_4_names_the_measures, recipient_step_6_taken, foreign_step_4_not_stored_in_china, foreign_step_5_names_the_recipient, foreign_step_6_names_the_storage, foreign_step_7_names_the_approval, foreign_step_8_approval_obtained, restriction_step_3_names_the_list, restriction_step_5_not_listed]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
