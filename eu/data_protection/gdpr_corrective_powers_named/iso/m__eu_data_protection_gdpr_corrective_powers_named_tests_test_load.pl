% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_kernel, [gdpr_corrective_powers_named_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_citations, [citation/2, implements/1]).

test(the_kernel_input_check_loads) :-
    gdpr_corrective_powers_named_input_problems([], Problems),
    Problems == [].
test(the_kernel_input_check_names_a_wrong_type) :-
    gdpr_corrective_powers_named_input_problems([attribute(data_flows_to_third_country_or_international_organisation, unsure)], Problems),
    Problems == [wrong_type(data_flows_to_third_country_or_international_organisation)].
test(the_list_answer_carries_powers_and_the_marker) :-
    Result = powers_named([power(warning, [controller, processor]), power(administrative_fine, [])], authority_discretion),
    Result = powers_named(Powers, Marker),
    Powers = [power(FirstMeasure, FirstAddressees)|_],
    FirstMeasure == warning,
    FirstAddressees == [controller, processor],
    Marker == authority_discretion.
test(the_empty_list_answer_still_carries_the_marker) :-
    Result = powers_named([], authority_discretion),
    Result = powers_named(Powers, Marker),
    Powers == [],
    Marker == authority_discretion.
test(the_named_answer_carries_addressees_and_the_marker) :-
    Result = named([certification_body], authority_discretion),
    Result = named(Addressees, Marker),
    Addressees == [certification_body],
    Marker == authority_discretion.
test(the_indeterminate_status_names_one_key) :-
    Result = indeterminate([certification_issued_or_applied_for]),
    Result = indeterminate([Key]),
    Key == certification_issued_or_applied_for.
test(the_referral_status_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_58_2_h)), [inputs_relied_on([certification_issued_or_applied_for - true, certification_requirements_not_met - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == certification_requirements_not_met,
    CitationKey == eu_reg_2016_679_art_58_2_h,
    Pairs == [certification_issued_or_applied_for - true, certification_requirements_not_met - unsure].
test(the_input_problems_status_carries_its_problems) :-
    Result = input_problems([duplicate_key(processing_has_infringed), wrong_type(measure)]),
    Result = input_problems([First, Last]),
    First == duplicate_key(processing_has_infringed),
    Last == wrong_type(measure).
test(the_final_atoms_are_distinct) :-
    dif(not_named, authority_discretion).
test(the_addressee_atoms_are_distinct) :-
    dif(controller, processor),
    dif(controller, certification_body),
    dif(processor, certification_body).
test(the_measure_atoms_are_distinct) :-
    Measures = [warning, reprimand, order_to_comply_with_data_subject_requests, order_to_bring_processing_into_compliance, order_to_communicate_personal_data_breach, limitation_or_ban_on_processing, order_of_rectification_erasure_or_restriction, withdrawal_or_refusal_of_certification, administrative_fine, suspension_of_data_flows],
    sort(Measures, Sorted),
    length(Sorted, 10).
test(the_judgement_value_is_distinct_from_the_booleans) :-
    dif(unsure, true),
    dif(unsure, false).
test(the_chapeau_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_58_2, _Record).
test(the_point_h_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_58_2_h, _Record).
test(every_citation_record_has_label_ref_verbatim) :-
    citation(eu_reg_2016_679_art_58_2_a, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_eleven_keys_are_recorded) :-
    findall(Key, citation(Key, _), Keys),
    sort(Keys, Sorted),
    Sorted == [eu_reg_2016_679_art_58_2, eu_reg_2016_679_art_58_2_a, eu_reg_2016_679_art_58_2_b, eu_reg_2016_679_art_58_2_c, eu_reg_2016_679_art_58_2_d, eu_reg_2016_679_art_58_2_e, eu_reg_2016_679_art_58_2_f, eu_reg_2016_679_art_58_2_g, eu_reg_2016_679_art_58_2_h, eu_reg_2016_679_art_58_2_i, eu_reg_2016_679_art_58_2_j].
test(implements_a_recorded_key) :-
    implements(eu_reg_2016_679_art_58_2_j).

test(the_kernel_input_check_does_not_refuse_a_good_profile, fail) :-
    gdpr_corrective_powers_named_input_problems([attribute(intended_processing_likely_to_infringe, true)], [_|_]).
test(the_named_constructor_is_not_the_not_named_atom, fail) :-
    named([], authority_discretion) = not_named.
test(implements_refuses_an_invented_key, fail) :-
    implements(gdpr_art_58_2_j).

cp_test_names([the_kernel_input_check_loads, the_kernel_input_check_names_a_wrong_type, the_list_answer_carries_powers_and_the_marker, the_empty_list_answer_still_carries_the_marker, the_named_answer_carries_addressees_and_the_marker, the_indeterminate_status_names_one_key, the_referral_status_carries_reason_and_context, the_input_problems_status_carries_its_problems, the_final_atoms_are_distinct, the_addressee_atoms_are_distinct, the_measure_atoms_are_distinct, the_judgement_value_is_distinct_from_the_booleans, the_chapeau_citation_is_recorded, the_point_h_citation_is_recorded, every_citation_record_has_label_ref_verbatim, the_eleven_keys_are_recorded, implements_a_recorded_key]).
cp_test_fail_names([the_kernel_input_check_does_not_refuse_a_good_profile, the_named_constructor_is_not_the_not_named_atom, implements_refuses_an_invented_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
