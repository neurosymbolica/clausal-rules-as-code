% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_content_kernel, [nis2_incident_report_content_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_content_citations, [citation/2, implements/1]).

test(the_content_requirement_atoms_are_distinct) :-
    dif(required, required_where_applicable),
    dif(required, required_where_available),
    dif(required, not_named_for_this_step),
    dif(required_where_applicable, required_where_available),
    dif(required_where_applicable, not_named_for_this_step),
    dif(required_where_available, not_named_for_this_step).
test(the_recipient_atoms_are_distinct) :-
    dif(csirt, competent_authority).
test(the_duty_atoms_are_distinct) :-
    dif(competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information),
    dif(competent_authority_forwards_notification_to_csirt, no_onward_transmission_duty),
    dif(single_point_of_contact_provided_with_relevant_information, no_onward_transmission_duty).
test(the_items_term_carries_item_and_qualifier) :-
    Result = items([item(relevant_status_updates, required), item(information_enabling_determination_of_cross_border_impact, required)]),
    Result = items([item(FirstItem, FirstQualifier)|RestItems]),
    FirstItem == relevant_status_updates,
    FirstQualifier == required,
    length(RestItems, 1).
test(the_empty_items_term_builds) :-
    Result = items([]),
    Result = items(Items),
    Items == [].
test(the_duties_term_carries_its_list_in_order) :-
    Result = duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information]),
    Result = duties([FirstDuty, SecondDuty]),
    FirstDuty == competent_authority_forwards_notification_to_csirt,
    SecondDuty == single_point_of_contact_provided_with_relevant_information.
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([member_state_provides_notification_to_competent_authority]),
    Result = indeterminate([MissingKey]),
    MissingKey == member_state_provides_notification_to_competent_authority.
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(significant_incident_cross_border_or_cross_sectoral, cite(eu_dir_2022_2555_art_23_1)), [inputs_relied_on([member_state_provides_notification_to_competent_authority - true, significant_incident_cross_border_or_cross_sectoral - unsure])]),
    Result = needs_legal_review(open_textured(InputKey, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    InputKey == significant_incident_cross_border_or_cross_sectoral,
    citation(CitationKey, _Record),
    Pairs == [member_state_provides_notification_to_competent_authority - true, significant_incident_cross_border_or_cross_sectoral - unsure].
test(the_input_problems_term_carries_its_list) :-
    Result = input_problems([wrong_type(step), wrong_type(content_item)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(step), wrong_type(content_item)].
test(an_empty_profile_has_no_problem) :-
    findall(Problems, nis2_incident_report_content_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, nis2_incident_report_content_input_problems([attribute(member_state_provides_notification_to_competent_authority, true), attribute(significant_incident_cross_border_or_cross_sectoral, unsure)], Problems), Answers),
    Answers == [[]].
test(an_atom_is_not_an_attribute_list) :-
    findall(Problems, nis2_incident_report_content_input_problems(nothing, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Problems, nis2_incident_report_content_input_problems(_Profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_list_with_a_foreign_element_is_not_an_attribute_list) :-
    findall(Problems, nis2_incident_report_content_input_problems([something], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(unsure_is_outside_the_fact_type) :-
    findall(Problems, nis2_incident_report_content_input_problems([attribute(member_state_provides_notification_to_competent_authority, unsure)], Problems), Answers),
    Answers == [[wrong_type(member_state_provides_notification_to_competent_authority)]].
test(a_repeated_contract_key_is_a_duplicate_only) :-
    findall(Problems, nis2_incident_report_content_input_problems([attribute(significant_incident_cross_border_or_cross_sectoral, true), attribute(significant_incident_cross_border_or_cross_sectoral, wrong)], Problems), Answers),
    Answers == [[duplicate_key(significant_incident_cross_border_or_cross_sectoral)]].
test(contract_problems_come_before_unknown_keys) :-
    findall(Problems, nis2_incident_report_content_input_problems([attribute(extra_question, 7), attribute(member_state_provides_notification_to_competent_authority, 1)], Problems), Answers),
    Answers == [[wrong_type(member_state_provides_notification_to_competent_authority), unknown_key(extra_question)]].
test(the_article_23_1_citation_is_recorded) :-
    citation(eu_dir_2022_2555_art_23_1, _Record).
test(the_point_e_citation_is_implemented) :-
    implements(eu_dir_2022_2555_art_23_4_e).
test(the_eleven_lexicon_keys_are_recorded) :-
    findall(Key, citation(Key, _Record), Keys),
    length(Keys, 11).

test(the_same_atom_is_not_distinct, fail) :-
    dif(csirt, csirt).
test(a_well_formed_profile_is_not_refused, fail) :-
    nis2_incident_report_content_input_problems([attribute(member_state_provides_notification_to_competent_authority, false)], [_|_]).
test(the_placeholder_citation_is_not_recorded, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([the_content_requirement_atoms_are_distinct, the_recipient_atoms_are_distinct, the_duty_atoms_are_distinct, the_items_term_carries_item_and_qualifier, the_empty_items_term_builds, the_duties_term_carries_its_list_in_order, the_indeterminate_term_names_one_key, the_referral_term_carries_reason_and_context, the_input_problems_term_carries_its_list, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, an_atom_is_not_an_attribute_list, an_unbound_profile_is_not_an_attribute_list, a_list_with_a_foreign_element_is_not_an_attribute_list, unsure_is_outside_the_fact_type, a_repeated_contract_key_is_a_duplicate_only, contract_problems_come_before_unknown_keys, the_article_23_1_citation_is_recorded, the_point_e_citation_is_implemented, the_eleven_lexicon_keys_are_recorded]).
cp_test_fail_names([the_same_atom_is_not_distinct, a_well_formed_profile_is_not_refused, the_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
