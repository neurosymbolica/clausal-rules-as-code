% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_information_to_lead_overseer_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_queries, [dora_ctpp_information_to_lead_overseer_profile_keys/1, dora_ctpp_information_to_lead_overseer_what_if/4]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_kernel, [dora_ctpp_information_to_lead_overseer_input_problems/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_dora_ctpp_information_to_lead_overseer, [document_content_requirement/4, document_content_items/3, template_information_category/3, application_information_scope/3, submission_duties/3, submission_compliance/4]).

test(profile_keys_are_the_contract_keys) :-
    dora_ctpp_information_to_lead_overseer_profile_keys(ProfileKeys),
    ProfileKeys == [provider_belongs_to_a_group, provided_through_channel_indicated_in_request, provided_in_form_set_out_by_lead_overseer, follows_structure_indicated_in_request, relevant_information_clearly_located, in_language_customary_in_international_finance, consistent_with_timeline_set_by_lead_overseer, provided_according_to_annex_template].
test(the_input_check_is_reexported) :-
    dora_ctpp_information_to_lead_overseer_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(lookup_a_content_requirement) :-
    document_content_requirement(interim_progress_report, related_supporting_documents, Result, Citations),
    Result == required_on_request,
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2025_295_art_3_2), cite(eu_reg_2025_295_art_3_2_a)], Sorted).
test(lookup_the_items_of_a_document) :-
    document_content_items(interim_progress_report, Result, _),
    Result == items([item(progress_of_implementation_of_actions_and_measures, required_on_request), item(related_supporting_documents, required_on_request)]).
test(lookup_a_template_category) :-
    template_information_category(tests_of_subcontractor_continuity_and_recovery_plans, Result, _),
    Result == category(business_continuity_and_contingency_planning).
test(lookup_the_application_scope_absent_key) :-
    findall(Result - Citations, application_information_scope([attribute(relevant_information_clearly_located, true)], Result, Citations), Answers),
    Answers == [indeterminate([provider_belongs_to_a_group]) - []].
test(surface_the_template_duties) :-
    submission_duties(subcontracting_template, duties(Duties), _),
    last(Duties, use_annex_template),
    length(Duties, 6).
test(determine_a_compliance_status) :-
    findall(Result, submission_compliance(final_report, [attribute(provided_in_form_set_out_by_lead_overseer, false)], Result, _), Results),
    Results == [not_compliant].
test(what_if_flips_not_compliant_to_compliant) :-
    dora_ctpp_information_to_lead_overseer_what_if(submission(remediation_plan_report, [attribute(relevant_information_clearly_located, true), attribute(in_language_customary_in_international_finance, true), attribute(consistent_with_timeline_set_by_lead_overseer, false)]), consistent_with_timeline_set_by_lead_overseer, true, Status),
    Status == compliant.
test(what_if_supplies_the_missing_key) :-
    dora_ctpp_information_to_lead_overseer_what_if(submission(interim_progress_report, [attribute(provided_in_form_set_out_by_lead_overseer, true), attribute(follows_structure_indicated_in_request, true), attribute(relevant_information_clearly_located, unsure), attribute(in_language_customary_in_international_finance, true)]), provided_through_channel_indicated_in_request, true, Status),
    Status = needs_legal_review(open_textured(relevant_information_clearly_located, cite(eu_reg_2025_295_art_4_2_b)), _).
test(what_if_replaces_every_occurrence_of_the_key) :-
    dora_ctpp_information_to_lead_overseer_what_if(submission(remediation_plan_report, [attribute(relevant_information_clearly_located, true), attribute(in_language_customary_in_international_finance, true), attribute(consistent_with_timeline_set_by_lead_overseer, true), attribute(consistent_with_timeline_set_by_lead_overseer, false)]), consistent_with_timeline_set_by_lead_overseer, true, Status),
    Status == compliant.
test(what_if_cannot_give_the_application_a_duty) :-
    findall(Status, dora_ctpp_information_to_lead_overseer_what_if(submission(designation_application, []), provided_through_channel_indicated_in_request, false, Status), Statuses),
    Statuses == [no_submission_duty_in_this_regulation].
test(what_if_out_of_type_value_is_refused) :-
    dora_ctpp_information_to_lead_overseer_what_if(submission(final_report, []), provided_through_channel_indicated_in_request, unsure, Status),
    Status == input_problems([wrong_type(provided_through_channel_indicated_in_request)]).

test(what_if_does_not_turn_a_false_key_compliant, fail) :-
    dora_ctpp_information_to_lead_overseer_what_if(submission(remediation_plan_report, [attribute(relevant_information_clearly_located, false), attribute(in_language_customary_in_international_finance, true), attribute(consistent_with_timeline_set_by_lead_overseer, false)]), consistent_with_timeline_set_by_lead_overseer, true, compliant).

cp_test_names([profile_keys_are_the_contract_keys, the_input_check_is_reexported, lookup_a_content_requirement, lookup_the_items_of_a_document, lookup_a_template_category, lookup_the_application_scope_absent_key, surface_the_template_duties, determine_a_compliance_status, what_if_flips_not_compliant_to_compliant, what_if_supplies_the_missing_key, what_if_replaces_every_occurrence_of_the_key, what_if_cannot_give_the_application_a_duty, what_if_out_of_type_value_is_refused]).
cp_test_fail_names([what_if_does_not_turn_a_false_key_compliant]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
