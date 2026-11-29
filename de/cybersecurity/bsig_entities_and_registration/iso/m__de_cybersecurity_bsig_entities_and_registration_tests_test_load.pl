% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_kernel, [bsig_entities_and_registration_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_citations, [citation/2, implements/1]).

test(the_class_atoms_are_distinct) :-
    Classes = [besonders_wichtige_einrichtung, wichtige_einrichtung, einrichtung_der_bundesverwaltung, not_covered, outside_the_act],
    sort(Classes, SortedClasses),
    length(Classes, ClassCount),
    length(SortedClasses, SortedCount),
    ClassCount == 5,
    SortedCount == 5.
test(the_strongest_classes_differ) :-
    dif(besonders_wichtige_einrichtung, wichtige_einrichtung),
    dif(not_covered, outside_the_act),
    dif(einrichtung_der_bundesverwaltung, besonders_wichtige_einrichtung).
test(the_duty_atoms_are_distinct) :-
    Duties = [registration_duty_section_33, registration_duty_sections_33_and_34, registration_duty_section_34, no_registration_duty],
    sort(Duties, SortedDuties),
    length(SortedDuties, SortedCount),
    SortedCount == 4.
test(the_registration_values_are_distinct) :-
    dif(section_33, section_34).
test(the_content_term_carries_the_five_items_in_order) :-
    Result = content([name_legal_form_and_commercial_register_number, address_and_current_contact_details_with_public_ip_address_ranges, relevant_sector_or_branche, member_states_in_which_services_of_the_einrichtungsarten_are_provided, competent_federal_and_land_supervisory_authorities]),
    Result = content(Items),
    length(Items, ItemCount),
    ItemCount == 5,
    Items = [FirstItem|_],
    FirstItem == name_legal_form_and_commercial_register_number.
test(the_content_term_carries_the_six_items_in_order) :-
    Result = content([name_of_the_einrichtung, sector_branche_and_einrichtungsart_as_in_anlage_1, address_of_main_establishment_and_other_establishments_or_of_representative, current_contact_details_of_the_einrichtung_and_of_its_representative, member_states_in_which_the_einrichtung_provides_services, public_ip_address_ranges_of_the_einrichtung]),
    Result = content(Items),
    length(Items, ItemCount),
    ItemCount == 6,
    last(Items, LastItem),
    LastItem == public_ip_address_ranges_of_the_einrichtung.
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([excluded_under_section_28_absatz_8]),
    Result = indeterminate(MissingKeys),
    MissingKeys == [excluded_under_section_28_absatz_8].
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]),
    Result = needs_legal_review(open_textured(JudgementKey, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    JudgementKey == activities_of_the_einrichtungsart_negligible,
    CitationKey == de_bsig_28_3_1,
    Pairs == [activities_of_the_einrichtungsart_negligible - unsure].
test(the_input_problems_term_destructures) :-
    Result = input_problems([wrong_type(employee_count), unknown_key(colour)]),
    Result = input_problems(Problems),
    Problems = [wrong_type(FirstKey), unknown_key(SecondKey)],
    FirstKey == employee_count,
    SecondKey == colour.
test(an_empty_profile_has_no_problem) :-
    findall(Problems, bsig_entities_and_registration_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(einrichtungsart, anlage_1_nummer_6_1_8), attribute(employee_count, 50), attribute(activities_of_the_einrichtungsart_negligible, unsure)],
    bsig_entities_and_registration_input_problems(Profile, Problems),
    Problems == [].
test(a_float_figure_is_wrong_type) :-
    bsig_entities_and_registration_input_problems([attribute(employee_count, 50.0)], Problems),
    Problems == [wrong_type(employee_count)].
test(unsure_for_a_crisp_key_is_wrong_type) :-
    bsig_entities_and_registration_input_problems([attribute(operator_of_critical_facility, unsure)], Problems),
    Problems == [wrong_type(operator_of_critical_facility)].
test(a_repeated_key_is_a_duplicate) :-
    bsig_entities_and_registration_input_problems([attribute(employee_count, 1), attribute(employee_count, 2)], Problems),
    Problems == [duplicate_key(employee_count)].
test(contract_problems_come_before_unknown_keys) :-
    bsig_entities_and_registration_input_problems([attribute(colour, red), attribute(employee_count, -1)], Problems),
    Problems == [wrong_type(employee_count), unknown_key(colour)].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, bsig_entities_and_registration_input_problems(colour, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(the_besonders_wichtige_citation_is_recorded) :-
    citation(de_bsig_28_1_1, Record),
    Record = [label - _, ref - _, verbatim - Verbatim],
    Verbatim == 'Als besonders wichtige Einrichtung gelten'.
test(the_registration_citation_is_recorded) :-
    citation(de_bsig_33_1_1, _Record).
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(de_bsig_34_2_1).

test(a_well_formed_profile_is_not_reported, fail) :-
    bsig_entities_and_registration_input_problems([attribute(employee_count, 50)], [_|_]).
test(the_placeholder_citation_is_gone, fail) :-
    citation(de_todo_primary_source, _Record).
test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(de_todo_primary_source).

cp_test_names([the_class_atoms_are_distinct, the_strongest_classes_differ, the_duty_atoms_are_distinct, the_registration_values_are_distinct, the_content_term_carries_the_five_items_in_order, the_content_term_carries_the_six_items_in_order, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_input_problems_term_destructures, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_float_figure_is_wrong_type, unsure_for_a_crisp_key_is_wrong_type, a_repeated_key_is_a_duplicate, contract_problems_come_before_unknown_keys, a_term_that_is_not_a_list_is_wrong_type_profile, the_besonders_wichtige_citation_is_recorded, the_registration_citation_is_recorded, the_provenance_marker_holds_for_a_recorded_key]).
cp_test_fail_names([a_well_formed_profile_is_not_reported, the_placeholder_citation_is_gone, the_provenance_marker_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
