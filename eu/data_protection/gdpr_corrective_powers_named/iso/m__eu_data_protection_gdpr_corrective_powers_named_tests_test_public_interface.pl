% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_gdpr_corrective_powers_named, [decide_gdpr_corrective_powers_named/2, gdpr_corrective_powers_named_status/2, gdpr_corrective_powers_named_checklist/2, gdpr_corrective_powers_named_decision_resolvable/1, gdpr_corrective_powers_named_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_fixtures, [gdpr_corrective_powers_named_subject/1, gdpr_corrective_powers_named_profile_for/2, gdpr_corrective_powers_named_assess/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_gdpr_corrective_powers_named, [corrective_powers_named/3, corrective_power_named/4]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_queries, [gdpr_corrective_powers_named_profile_keys/1, gdpr_corrective_powers_named_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_kernel, [gdpr_corrective_powers_named_input_problems/2]).

expected_status(all_powers_named, powers_named([power(warning, [controller, processor]), power(reprimand, [controller, processor]), power(order_to_comply_with_data_subject_requests, [controller, processor]), power(order_to_bring_processing_into_compliance, [controller, processor]), power(order_to_communicate_personal_data_breach, [controller]), power(limitation_or_ban_on_processing, []), power(order_of_rectification_erasure_or_restriction, []), power(withdrawal_or_refusal_of_certification, [certification_body]), power(administrative_fine, []), power(suspension_of_data_flows, [])], authority_discretion)).
expected_status(no_power_named, powers_named([], authority_discretion)).
expected_status(likely_infringement_warning, powers_named([power(warning, [controller, processor]), power(limitation_or_ban_on_processing, [])], authority_discretion)).
expected_status(infringement_found, powers_named([power(reprimand, [controller, processor]), power(order_to_bring_processing_into_compliance, [controller, processor]), power(limitation_or_ban_on_processing, []), power(administrative_fine, [])], authority_discretion)).
expected_status(data_subject_request_made, powers_named([power(order_to_comply_with_data_subject_requests, [controller, processor])], authority_discretion)).
expected_status(personal_data_breach_occurred, powers_named([power(order_to_communicate_personal_data_breach, [controller])], authority_discretion)).
expected_status(erasure_ground_met, powers_named([power(order_of_rectification_erasure_or_restriction, [])], authority_discretion)).
expected_status(certification_failed, powers_named([power(withdrawal_or_refusal_of_certification, [certification_body])], authority_discretion)).
expected_status(certification_requirements_still_met, powers_named([], authority_discretion)).
expected_status(data_flows_abroad, powers_named([power(suspension_of_data_flows, [])], authority_discretion)).
expected_status(intended_processing_not_stated, indeterminate([intended_processing_likely_to_infringe])).
expected_status(intended_processing_unsure, needs_legal_review(open_textured(intended_processing_likely_to_infringe, cite(eu_reg_2016_679_art_58_2_a)), [inputs_relied_on([intended_processing_likely_to_infringe - unsure, processing_has_infringed - false, data_subject_request_to_exercise_rights_made - false, processing_not_in_compliance - false, personal_data_breach_occurred - false, rectification_erasure_or_restriction_ground_met - false, certification_issued_or_applied_for - false, certification_requirements_not_met - false, data_flows_to_third_country_or_international_organisation - false])])).
expected_status(unsure_judgement_with_request_not_stated, indeterminate([data_subject_request_to_exercise_rights_made])).
expected_status(certification_keys_not_stated, indeterminate([certification_issued_or_applied_for])).
expected_status(certification_requirements_unsure, needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_58_2_h)), [inputs_relied_on([intended_processing_likely_to_infringe - false, processing_has_infringed - false, data_subject_request_to_exercise_rights_made - false, processing_not_in_compliance - false, personal_data_breach_occurred - false, rectification_erasure_or_restriction_ground_met - false, certification_issued_or_applied_for - true, certification_requirements_not_met - unsure, data_flows_to_third_country_or_international_organisation - false])])).
expected_status(certification_not_applied_requirements_unsure, powers_named([], authority_discretion)).
expected_status(stranger_key, input_problems([unknown_key(stranger)])).
expected_status(breach_stated_unsure, input_problems([wrong_type(personal_data_breach_occurred)])).
expected_status(infringement_stated_twice, input_problems([duplicate_key(processing_has_infringed)])).

subject_matches(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, gdpr_corrective_powers_named_assess(Subject, gdpr_corrective_powers_named_verdict(Status, _)), Statuses),
    Statuses == [Expected].

subject_has_a_checklist(Subject) :-
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    gdpr_corrective_powers_named_checklist(Profile, [_|_]),
    gdpr_corrective_powers_named_decision_resolvable(Profile).

every_item_cited([]).
every_item_cited([item(_, _, cite(_))|Items]) :-
    every_item_cited(Items).

the_eleven_citations(Citations) :-
    sort([cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_a), cite(eu_reg_2016_679_art_58_2_b), cite(eu_reg_2016_679_art_58_2_c), cite(eu_reg_2016_679_art_58_2_d), cite(eu_reg_2016_679_art_58_2_e), cite(eu_reg_2016_679_art_58_2_f), cite(eu_reg_2016_679_art_58_2_g), cite(eu_reg_2016_679_art_58_2_h), cite(eu_reg_2016_679_art_58_2_i), cite(eu_reg_2016_679_art_58_2_j)], Citations).

test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject, gdpr_corrective_powers_named_subject(Subject), Subjects),
    length(Subjects, 19),
    maplist(subject_matches, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, gdpr_corrective_powers_named_subject(Subject), Subjects),
    maplist(subject_has_a_checklist, Subjects).
test(every_status_functor_is_in_the_vocabulary) :-
    gdpr_corrective_powers_named_status_values(StatusValues),
    gdpr_corrective_powers_named_assess(certification_requirements_unsure, gdpr_corrective_powers_named_verdict(Status, _)),
    functor(Status, Name, _),
    member(Name, StatusValues).
test(all_powers_named_names_ten_powers) :-
    gdpr_corrective_powers_named_assess(all_powers_named, gdpr_corrective_powers_named_verdict(powers_named(Powers, authority_discretion), Citations)),
    length(Powers, 10),
    sort(Citations, Sorted),
    the_eleven_citations(Sorted).
test(no_power_named_names_an_empty_list_with_the_eleven_citations) :-
    gdpr_corrective_powers_named_assess(no_power_named, gdpr_corrective_powers_named_verdict(Status, Citations)),
    Status == powers_named([], authority_discretion),
    sort(Citations, Sorted),
    the_eleven_citations(Sorted).
test(an_infringement_names_its_four_powers) :-
    gdpr_corrective_powers_named_status_of(infringement_found, Status),
    Status = powers_named(Powers, authority_discretion),
    length(Powers, 4).
test(certification_failed_names_the_certification_body) :-
    gdpr_corrective_powers_named_status_of(certification_failed, Status),
    Status == powers_named([power(withdrawal_or_refusal_of_certification, [certification_body])], authority_discretion).
test(a_missing_key_is_indeterminate_with_no_citation) :-
    gdpr_corrective_powers_named_assess(intended_processing_not_stated, gdpr_corrective_powers_named_verdict(Status, Citations)),
    Status == indeterminate([intended_processing_likely_to_infringe]),
    Citations == [].
test(an_unsure_judgement_is_referred_with_no_citation) :-
    gdpr_corrective_powers_named_assess(intended_processing_unsure, gdpr_corrective_powers_named_verdict(needs_legal_review(_, _), Citations)),
    Citations == [].
test(a_missing_key_is_asked_before_an_unsure_judgement_is_referred) :-
    gdpr_corrective_powers_named_status_of(unsure_judgement_with_request_not_stated, Status),
    Status == indeterminate([data_subject_request_to_exercise_rights_made]).
test(a_certification_not_applied_for_settles_an_unsure_requirement) :-
    gdpr_corrective_powers_named_status_of(certification_not_applied_requirements_unsure, Status),
    Status == powers_named([], authority_discretion).
test(input_problems_come_with_no_citation) :-
    gdpr_corrective_powers_named_assess(stranger_key, gdpr_corrective_powers_named_verdict(Status, Citations)),
    Status == input_problems([unknown_key(stranger)]),
    Citations == [].
test(the_list_query_has_exactly_one_answer) :-
    gdpr_corrective_powers_named_profile_for(infringement_found, Profile),
    findall(Result - Citations, corrective_powers_named(Profile, Result, Citations), Answers),
    length(Answers, 1).
test(a_warning_is_named_for_a_likely_infringement) :-
    gdpr_corrective_powers_named_profile_for(likely_infringement_warning, Profile),
    findall(Result - Citations, corrective_power_named(Profile, warning, Result, Citations), Answers),
    Answers == [named([controller, processor], authority_discretion) - [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_a)]].
test(a_warning_is_not_named_without_one) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    corrective_power_named(Profile, warning, Result, Citations),
    Result == not_named,
    Citations == [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_a)].
test(the_breach_order_addresses_the_controller_only) :-
    gdpr_corrective_powers_named_profile_for(personal_data_breach_occurred, Profile),
    corrective_power_named(Profile, order_to_communicate_personal_data_breach, Result, _),
    Result == named([controller], authority_discretion).
test(the_withdrawal_is_named_for_a_failed_certification) :-
    gdpr_corrective_powers_named_profile_for(certification_failed, Profile),
    corrective_power_named(Profile, withdrawal_or_refusal_of_certification, Result, Citations),
    Result == named([certification_body], authority_discretion),
    Citations == [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_h)].
test(the_withdrawal_is_not_named_while_requirements_are_met) :-
    gdpr_corrective_powers_named_profile_for(certification_requirements_still_met, Profile),
    corrective_power_named(Profile, withdrawal_or_refusal_of_certification, Result, _),
    Result == not_named.
test(the_limitation_refers_on_its_unsure_key_with_its_own_pairs) :-
    gdpr_corrective_powers_named_profile_for(intended_processing_unsure, Profile),
    corrective_power_named(Profile, limitation_or_ban_on_processing, Result, Citations),
    Result == needs_legal_review(open_textured(intended_processing_likely_to_infringe, cite(eu_reg_2016_679_art_58_2_a)), [inputs_relied_on([intended_processing_likely_to_infringe - unsure, processing_has_infringed - false, processing_not_in_compliance - false])]),
    Citations == [].
test(the_withdrawal_refers_an_unsure_requirement_with_its_own_pairs) :-
    gdpr_corrective_powers_named_profile_for(certification_requirements_unsure, Profile),
    corrective_power_named(Profile, withdrawal_or_refusal_of_certification, Result, []),
    Result == needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_58_2_h)), [inputs_relied_on([certification_issued_or_applied_for - true, certification_requirements_not_met - unsure])]).
test(the_withdrawal_asks_first_for_the_certification) :-
    gdpr_corrective_powers_named_profile_for(certification_keys_not_stated, Profile),
    corrective_power_named(Profile, withdrawal_or_refusal_of_certification, Result, []),
    Result == indeterminate([certification_issued_or_applied_for]).
test(a_key_the_point_does_not_read_does_not_matter) :-
    gdpr_corrective_powers_named_profile_for(intended_processing_not_stated, Profile),
    corrective_power_named(Profile, suspension_of_data_flows, Result, _),
    Result == not_named.
test(an_unknown_measure_follows_the_profile_problems) :-
    gdpr_corrective_powers_named_profile_for(stranger_key, Profile),
    findall(Result - Citations, corrective_power_named(Profile, caution, Result, Citations), Answers),
    Answers == [input_problems([unknown_key(stranger), wrong_type(measure)]) - []].
test(the_checklist_has_ten_cited_items) :-
    gdpr_corrective_powers_named_profile_for(certification_requirements_unsure, Profile),
    gdpr_corrective_powers_named_checklist(Profile, Items),
    length(Items, 10),
    every_item_cited(Items),
    member(item(withdrawal_or_refusal_of_certification, open_by_judgement(certification_requirements_not_met), cite(eu_reg_2016_679_art_58_2_h)), Items).
test(the_checklist_marks_named_points) :-
    gdpr_corrective_powers_named_profile_for(data_flows_abroad, Profile),
    gdpr_corrective_powers_named_checklist(Profile, Items),
    member(item(suspension_of_data_flows, named, cite(eu_reg_2016_679_art_58_2_j)), Items).
test(the_facade_verdict_carries_the_list_answer) :-
    gdpr_corrective_powers_named_profile_for(erasure_ground_met, Profile),
    decide_gdpr_corrective_powers_named(Profile, gdpr_corrective_powers_named_verdict(Status, _)),
    Status == powers_named([power(order_of_rectification_erasure_or_restriction, [])], authority_discretion).
test(the_input_check_finds_no_problem_in_a_good_fixture) :-
    gdpr_corrective_powers_named_profile_for(infringement_found, Profile),
    gdpr_corrective_powers_named_input_problems(Profile, Problems),
    Problems == [].
test(the_input_check_finds_the_duplicate) :-
    gdpr_corrective_powers_named_profile_for(infringement_stated_twice, Profile),
    gdpr_corrective_powers_named_input_problems(Profile, Problems),
    Problems == [duplicate_key(processing_has_infringed)].
test(the_schema_lists_the_nine_keys) :-
    gdpr_corrective_powers_named_profile_keys(Keys),
    length(Keys, 9).
test(a_what_if_infringement_changes_the_list) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    findall(Status, gdpr_corrective_powers_named_what_if(Profile, processing_has_infringed, true, Status), Statuses),
    Statuses == [powers_named([power(reprimand, [controller, processor]), power(limitation_or_ban_on_processing, []), power(administrative_fine, [])], authority_discretion)].
test(a_what_if_answer_settles_the_missing_key) :-
    gdpr_corrective_powers_named_profile_for(intended_processing_not_stated, Profile),
    gdpr_corrective_powers_named_what_if(Profile, intended_processing_likely_to_infringe, false, Status),
    Status == powers_named([], authority_discretion).

test(no_power_named_names_no_power, fail) :-
    gdpr_corrective_powers_named_assess(no_power_named, gdpr_corrective_powers_named_verdict(powers_named([_|_], _), _)).
test(certification_requirements_still_met_names_no_withdrawal, fail) :-
    gdpr_corrective_powers_named_status_of(certification_requirements_still_met, powers_named([_|_], _)).
test(a_missing_key_is_not_referred, fail) :-
    gdpr_corrective_powers_named_status_of(intended_processing_not_stated, needs_legal_review(_, _)).
test(a_certification_not_applied_for_is_not_referred, fail) :-
    gdpr_corrective_powers_named_status_of(certification_not_applied_requirements_unsure, needs_legal_review(_, _)).
test(a_profile_with_problems_names_no_power, fail) :-
    gdpr_corrective_powers_named_status_of(breach_stated_unsure, powers_named(_, _)).
test(a_warning_without_a_likely_infringement_is_not_named_named, fail) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    corrective_power_named(Profile, warning, named(_, _), _).

gdpr_corrective_powers_named_status_of(Subject, Status) :-
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    gdpr_corrective_powers_named_status(Profile, Status).

cp_test_names([every_subject_resolves_to_its_expected_status, every_subject_has_a_non_empty_checklist, every_status_functor_is_in_the_vocabulary, all_powers_named_names_ten_powers, no_power_named_names_an_empty_list_with_the_eleven_citations, an_infringement_names_its_four_powers, certification_failed_names_the_certification_body, a_missing_key_is_indeterminate_with_no_citation, an_unsure_judgement_is_referred_with_no_citation, a_missing_key_is_asked_before_an_unsure_judgement_is_referred, a_certification_not_applied_for_settles_an_unsure_requirement, input_problems_come_with_no_citation, the_list_query_has_exactly_one_answer, a_warning_is_named_for_a_likely_infringement, a_warning_is_not_named_without_one, the_breach_order_addresses_the_controller_only, the_withdrawal_is_named_for_a_failed_certification, the_withdrawal_is_not_named_while_requirements_are_met, the_limitation_refers_on_its_unsure_key_with_its_own_pairs, the_withdrawal_refers_an_unsure_requirement_with_its_own_pairs, the_withdrawal_asks_first_for_the_certification, a_key_the_point_does_not_read_does_not_matter, an_unknown_measure_follows_the_profile_problems, the_checklist_has_ten_cited_items, the_checklist_marks_named_points, the_facade_verdict_carries_the_list_answer, the_input_check_finds_no_problem_in_a_good_fixture, the_input_check_finds_the_duplicate, the_schema_lists_the_nine_keys, a_what_if_infringement_changes_the_list, a_what_if_answer_settles_the_missing_key]).
cp_test_fail_names([no_power_named_names_no_power, certification_requirements_still_met_names_no_withdrawal, a_missing_key_is_not_referred, a_certification_not_applied_for_is_not_referred, a_profile_with_problems_names_no_power, a_warning_without_a_likely_infringement_is_not_named_named]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
