% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_gdpr_corrective_powers_named, [decide_gdpr_corrective_powers_named/2, corrective_powers_named/3, corrective_power_named/4, gdpr_corrective_powers_named_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_fixtures, [gdpr_corrective_powers_named_profile_for/2]).

ten_measures([warning, reprimand, order_to_comply_with_data_subject_requests, order_to_bring_processing_into_compliance, order_to_communicate_personal_data_breach, limitation_or_ban_on_processing, order_of_rectification_erasure_or_restriction, withdrawal_or_refusal_of_certification, administrative_fine, suspension_of_data_flows]).

list_results(Subject, Results) :-
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    findall(Result, corrective_powers_named(Profile, Result, _), Results).

list_answers(Subject, Answers) :-
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    findall(Result - Citations, corrective_powers_named(Profile, Result, Citations), Answers).

named_measures(Profile, NamedMeasures) :-
    ten_measures(Measures),
    findall(Measure, (member(Measure, Measures), corrective_power_named(Profile, Measure, named(_, authority_discretion), _)), NamedMeasures).

eleven_citations(Sorted) :-
    sort([cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_a), cite(eu_reg_2016_679_art_58_2_b), cite(eu_reg_2016_679_art_58_2_c), cite(eu_reg_2016_679_art_58_2_d), cite(eu_reg_2016_679_art_58_2_e), cite(eu_reg_2016_679_art_58_2_f), cite(eu_reg_2016_679_art_58_2_g), cite(eu_reg_2016_679_art_58_2_h), cite(eu_reg_2016_679_art_58_2_i), cite(eu_reg_2016_679_art_58_2_j)], Sorted).

test(every_point_named_lists_the_ten_powers_in_point_order) :-
    list_results(all_powers_named, Results),
    Results == [powers_named([power(warning, [controller, processor]), power(reprimand, [controller, processor]), power(order_to_comply_with_data_subject_requests, [controller, processor]), power(order_to_bring_processing_into_compliance, [controller, processor]), power(order_to_communicate_personal_data_breach, [controller]), power(limitation_or_ban_on_processing, []), power(order_of_rectification_erasure_or_restriction, []), power(withdrawal_or_refusal_of_certification, [certification_body]), power(administrative_fine, []), power(suspension_of_data_flows, [])], authority_discretion)].
test(no_point_named_gives_the_empty_list_with_the_marker) :-
    list_results(no_power_named, Results),
    Results == [powers_named([], authority_discretion)].
test(a_likely_infringement_names_the_warning_and_the_limitation) :-
    list_results(likely_infringement_warning, Results),
    Results == [powers_named([power(warning, [controller, processor]), power(limitation_or_ban_on_processing, [])], authority_discretion)].
test(an_infringement_not_in_compliance_names_four_powers) :-
    list_results(infringement_found, Results),
    Results == [powers_named([power(reprimand, [controller, processor]), power(order_to_bring_processing_into_compliance, [controller, processor]), power(limitation_or_ban_on_processing, []), power(administrative_fine, [])], authority_discretion)].
test(a_request_names_the_order_to_comply) :-
    list_results(data_subject_request_made, Results),
    Results == [powers_named([power(order_to_comply_with_data_subject_requests, [controller, processor])], authority_discretion)].
test(a_breach_names_the_order_to_communicate_to_the_controller) :-
    list_results(personal_data_breach_occurred, Results),
    Results == [powers_named([power(order_to_communicate_personal_data_breach, [controller])], authority_discretion)].
test(a_ground_names_the_order_of_rectification) :-
    list_results(erasure_ground_met, Results),
    Results == [powers_named([power(order_of_rectification_erasure_or_restriction, [])], authority_discretion)].
test(a_failed_certification_names_the_withdrawal) :-
    list_results(certification_failed, Results),
    Results == [powers_named([power(withdrawal_or_refusal_of_certification, [certification_body])], authority_discretion)].
test(a_certification_still_meeting_its_requirements_names_nothing) :-
    list_results(certification_requirements_still_met, Results),
    Results == [powers_named([], authority_discretion)].
test(data_flows_abroad_name_the_suspension) :-
    list_results(data_flows_abroad, Results),
    Results == [powers_named([power(suspension_of_data_flows, [])], authority_discretion)].
test(the_final_list_cites_the_chapeau_and_the_ten_points) :-
    list_answers(certification_failed, [_ - Citations]),
    sort(Citations, Sorted),
    eleven_citations(Expected),
    Sorted == Expected.
test(the_first_missing_key_is_named) :-
    list_answers(intended_processing_not_stated, Answers),
    Answers == [indeterminate([intended_processing_likely_to_infringe]) - []].
test(a_missing_key_is_named_before_an_unsure_judgement) :-
    list_answers(unsure_judgement_with_request_not_stated, Answers),
    Answers == [indeterminate([data_subject_request_to_exercise_rights_made]) - []].
test(both_certification_keys_absent_name_the_first) :-
    list_answers(certification_keys_not_stated, Answers),
    Answers == [indeterminate([certification_issued_or_applied_for]) - []].
test(an_unsure_intended_processing_goes_to_a_lawyer) :-
    list_answers(intended_processing_unsure, Answers),
    Answers == [needs_legal_review(open_textured(intended_processing_likely_to_infringe, cite(eu_reg_2016_679_art_58_2_a)), [inputs_relied_on([intended_processing_likely_to_infringe - unsure, processing_has_infringed - false, data_subject_request_to_exercise_rights_made - false, processing_not_in_compliance - false, personal_data_breach_occurred - false, rectification_erasure_or_restriction_ground_met - false, certification_issued_or_applied_for - false, certification_requirements_not_met - false, data_flows_to_third_country_or_international_organisation - false])]) - []].
test(an_unsure_requirement_without_a_certification_is_settled) :-
    list_results(certification_not_applied_requirements_unsure, Results),
    Results == [powers_named([], authority_discretion)].
test(input_problems_carry_no_citation) :-
    list_answers(stranger_key, Answers),
    Answers == [input_problems([unknown_key(stranger)]) - []].
test(the_single_query_enumerates_the_infringement_powers) :-
    gdpr_corrective_powers_named_profile_for(infringement_found, Profile),
    named_measures(Profile, NamedMeasures),
    NamedMeasures == [reprimand, order_to_bring_processing_into_compliance, limitation_or_ban_on_processing, administrative_fine].
test(the_single_query_reads_out_the_point_citations) :-
    gdpr_corrective_powers_named_profile_for(data_flows_abroad, Profile),
    findall(Result - Citations, corrective_power_named(Profile, suspension_of_data_flows, Result, Citations), Answers),
    Answers == [named([], authority_discretion) - [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_j)]].
test(the_single_query_reads_out_a_point_f_referral) :-
    findall(Result - Citations, corrective_power_named([attribute(intended_processing_likely_to_infringe, unsure), attribute(processing_has_infringed, false), attribute(processing_not_in_compliance, false)], limitation_or_ban_on_processing, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(intended_processing_likely_to_infringe, cite(eu_reg_2016_679_art_58_2_a)), [inputs_relied_on([intended_processing_likely_to_infringe - unsure, processing_has_infringed - false, processing_not_in_compliance - false])]) - []].
test(the_verdict_of_a_final_answer_carries_citations) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    decide_gdpr_corrective_powers_named(Profile, gdpr_corrective_powers_named_verdict(powers_named([], authority_discretion), [_|_])).
test(the_verdict_of_a_status_carries_none) :-
    gdpr_corrective_powers_named_profile_for(intended_processing_not_stated, Profile),
    decide_gdpr_corrective_powers_named(Profile, gdpr_corrective_powers_named_verdict(indeterminate(_), Citations)),
    Citations == [].
test(the_checklist_reads_out_one_item_per_point) :-
    gdpr_corrective_powers_named_profile_for(infringement_found, Profile),
    gdpr_corrective_powers_named_checklist(Profile, Items),
    Items == [item(warning, not_named, cite(eu_reg_2016_679_art_58_2_a)), item(reprimand, named, cite(eu_reg_2016_679_art_58_2_b)), item(order_to_comply_with_data_subject_requests, not_named, cite(eu_reg_2016_679_art_58_2_c)), item(order_to_bring_processing_into_compliance, named, cite(eu_reg_2016_679_art_58_2_d)), item(order_to_communicate_personal_data_breach, not_named, cite(eu_reg_2016_679_art_58_2_e)), item(limitation_or_ban_on_processing, named, cite(eu_reg_2016_679_art_58_2_f)), item(order_of_rectification_erasure_or_restriction, not_named, cite(eu_reg_2016_679_art_58_2_g)), item(withdrawal_or_refusal_of_certification, not_named, cite(eu_reg_2016_679_art_58_2_h)), item(administrative_fine, named, cite(eu_reg_2016_679_art_58_2_i)), item(suspension_of_data_flows, not_named, cite(eu_reg_2016_679_art_58_2_j))].

cp_test_names([every_point_named_lists_the_ten_powers_in_point_order, no_point_named_gives_the_empty_list_with_the_marker, a_likely_infringement_names_the_warning_and_the_limitation, an_infringement_not_in_compliance_names_four_powers, a_request_names_the_order_to_comply, a_breach_names_the_order_to_communicate_to_the_controller, a_ground_names_the_order_of_rectification, a_failed_certification_names_the_withdrawal, a_certification_still_meeting_its_requirements_names_nothing, data_flows_abroad_name_the_suspension, the_final_list_cites_the_chapeau_and_the_ten_points, the_first_missing_key_is_named, a_missing_key_is_named_before_an_unsure_judgement, both_certification_keys_absent_name_the_first, an_unsure_intended_processing_goes_to_a_lawyer, an_unsure_requirement_without_a_certification_is_settled, input_problems_carry_no_citation, the_single_query_enumerates_the_infringement_powers, the_single_query_reads_out_the_point_citations, the_single_query_reads_out_a_point_f_referral, the_verdict_of_a_final_answer_carries_citations, the_verdict_of_a_status_carries_none, the_checklist_reads_out_one_item_per_point]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
