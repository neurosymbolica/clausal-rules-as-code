% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_cross_border_transfer_queries, [pipl_cross_border_transfer_profile_keys/1, pipl_cross_border_transfer_what_if/4]).
:- use_module(m__cn_pipl_cross_border_transfer_kernel, [pipl_cross_border_transfer_input_problems/2]).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [decide_pipl_cross_border_transfer/2, pipl_cross_border_transfer_checklist/2]).
:- use_module(m__cn_pipl_cross_border_transfer_fixtures, [pipl_cross_border_transfer_profile_for/2]).

what_if_statuses(Subject, OverriddenKey, NewValue, Statuses) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    findall(Status, pipl_cross_border_transfer_what_if(Profile, OverriddenKey, NewValue, Status), Statuses).

met_item(item(_, met, [cite(_)|_])).

test(profile_keys_are_the_contract_keys) :-
    pipl_cross_border_transfer_profile_keys(ProfileKeys),
    ProfileKeys == [pinned_text_in_force_at_provision, decides_purposes_and_means, processing_in_china, personal_information_of_individuals_in_china, offers_products_or_services_to_individuals_in_china, analyses_or_evaluates_individuals_in_china, other_case_prescribed_by_law, collected_or_generated_in_china, critical_information_infrastructure_operator, reaches_prescribed_quantity, security_assessment_passed, security_assessment_dispensed_with, protection_certification_obtained, standard_contract_concluded, other_prescribed_condition_met, treaty_conditions_followed, individuals_informed_of_transfer_matters, separate_consent_obtained, necessary_measures_taken, recipient_is_foreign_judicial_or_enforcement_body, stored_in_china, competent_authority_approved, recipient_on_restriction_list].
test(the_input_check_accepts_a_well_formed_fixture) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    findall(Problems, pipl_cross_border_transfer_input_problems(Profile, Problems), Solutions),
    Solutions == [[]].
test(the_input_check_lists_the_malformed_fixture_problems_in_order) :-
    pipl_cross_border_transfer_profile_for(malformed_profile, Profile),
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    Problems == [wrong_type(processing_in_china), duplicate_key(security_assessment_passed), unknown_key(recipient_country)].
test(what_if_a_standard_contract_is_concluded_the_provision_is_eligible) :-
    what_if_statuses(domestic_handler_without_route, standard_contract_concluded, true, Statuses),
    Statuses == [eligible].
test(what_if_consent_is_refused_the_provision_is_ineligible) :-
    what_if_statuses(domestic_handler_standard_contract, separate_consent_obtained, false, Statuses),
    Statuses == [ineligible].
test(what_if_consent_is_unsure_the_provision_is_undetermined) :-
    what_if_statuses(domestic_handler_standard_contract, separate_consent_obtained, unsure, Statuses),
    Statuses == [undetermined].
test(what_if_the_recipient_is_listed_the_provision_is_ineligible) :-
    what_if_statuses(domestic_handler_standard_contract, recipient_on_restriction_list, true, Statuses),
    Statuses == [ineligible].
test(what_if_the_operator_obtains_a_dispensation_it_is_eligible) :-
    what_if_statuses(infrastructure_operator_without_assessment, security_assessment_dispensed_with, true, Statuses),
    Statuses == [eligible].
test(what_if_overriding_a_present_key_adds_no_duplicate) :-
    what_if_statuses(domestic_handler_standard_contract, pinned_text_in_force_at_provision, true, Statuses),
    Statuses == [eligible].
test(what_if_a_malformed_profile_stays_input_invalid) :-
    what_if_statuses(malformed_profile, processing_in_china, true, Statuses),
    Statuses == [input_invalid].
test(the_eligibility_verdict_is_one_answer) :-
    pipl_cross_border_transfer_profile_for(foreign_court_request_approved, Profile),
    findall(Status, decide_pipl_cross_border_transfer(Profile, pipl_cross_border_transfer_verdict(Status, _)), Statuses),
    Statuses == [eligible].
test(the_eligibility_verdict_for_a_prohibited_provision) :-
    pipl_cross_border_transfer_profile_for(foreign_court_request_unapproved, Profile),
    decide_pipl_cross_border_transfer(Profile, pipl_cross_border_transfer_verdict(ineligible, _)).
test(a_compliant_checklist_cites_every_met_item) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    pipl_cross_border_transfer_checklist(Profile, Checklist),
    length(Checklist, 7),
    maplist(met_item, Checklist).
test(a_refused_consent_checklist_names_the_unmet_item_with_its_citation) :-
    pipl_cross_border_transfer_profile_for(consent_refused, Profile),
    pipl_cross_border_transfer_checklist(Profile, Checklist),
    member(item(notice_and_consent, unmet(requirement_not_met), [cite(cn_pipl_art_39_p1)]), Checklist).
test(an_operator_checklist_reports_the_storage_duty) :-
    pipl_cross_border_transfer_profile_for(infrastructure_operator_dispensed, Profile),
    pipl_cross_border_transfer_checklist(Profile, Checklist),
    member(item(storage_within_territory, applies(store_in_china), [cite(cn_pipl_art_40_p1)]), Checklist).
test(an_unsure_handler_checklist_keeps_the_referral_open) :-
    pipl_cross_border_transfer_profile_for(handler_status_unsure, Profile),
    pipl_cross_border_transfer_checklist(Profile, Checklist),
    member(item(scope_and_handler, unknown(needs_legal_review(open_textured(decides_purposes_and_means, cite(cn_pipl_art_73_p1_i1)), [inputs_relied_on([decides_purposes_and_means - unsure])])), _), Checklist).

test(what_if_does_not_repair_a_malformed_profile, fail) :-
    pipl_cross_border_transfer_profile_for(malformed_profile, Profile),
    pipl_cross_border_transfer_what_if(Profile, processing_in_china, true, undetermined).

cp_test_names([profile_keys_are_the_contract_keys, the_input_check_accepts_a_well_formed_fixture, the_input_check_lists_the_malformed_fixture_problems_in_order, what_if_a_standard_contract_is_concluded_the_provision_is_eligible, what_if_consent_is_refused_the_provision_is_ineligible, what_if_consent_is_unsure_the_provision_is_undetermined, what_if_the_recipient_is_listed_the_provision_is_ineligible, what_if_the_operator_obtains_a_dispensation_it_is_eligible, what_if_overriding_a_present_key_adds_no_duplicate, what_if_a_malformed_profile_stays_input_invalid, the_eligibility_verdict_is_one_answer, the_eligibility_verdict_for_a_prohibited_provision, a_compliant_checklist_cites_every_met_item, a_refused_consent_checklist_names_the_unmet_item_with_its_citation, an_operator_checklist_reports_the_storage_duty, an_unsure_handler_checklist_keeps_the_referral_open]).
cp_test_fail_names([what_if_does_not_repair_a_malformed_profile]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
