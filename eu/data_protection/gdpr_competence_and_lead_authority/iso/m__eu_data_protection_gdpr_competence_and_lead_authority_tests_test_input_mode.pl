% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [lead_authority_check/3, case_handling_check/3, interlocutor_check/3, gdpr_competence_and_lead_authority_status/2, gdpr_competence_and_lead_authority_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_profile_for/2]).

test(lead_bound_in_ireland) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    lead_authority_check(Profile, competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(lead_bound_scope_does_not_apply) :-
    gdpr_competence_and_lead_authority_profile_for(lead_scope_does_not_apply, Profile),
    lead_authority_check(Profile, competence_result(gdpr_does_not_apply, no_authority_named), []).
test(lead_bound_article_55_2) :-
    gdpr_competence_and_lead_authority_profile_for(lead_article_55_2_body, Profile),
    lead_authority_check(Profile, competence_result(article_55_2_applies, no_authority_named), [cite(eu_reg_2016_679_art_55_2)]).
test(lead_bound_not_cross_border) :-
    gdpr_competence_and_lead_authority_profile_for(lead_not_cross_border, Profile),
    lead_authority_check(Profile, competence_result(no_lead_processing_not_cross_border, no_authority_named), [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_1)]).
test(lead_bound_no_establishment) :-
    gdpr_competence_and_lead_authority_profile_for(lead_no_establishment_identified, Profile),
    lead_authority_check(Profile, competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named), [cite(eu_reg_2016_679_art_56_1)]).
test(case_bound_member_state_concerned) :-
    gdpr_competence_and_lead_authority_profile_for(case_article_55_2_member_state_concerned, Profile),
    case_handling_check(Profile, competence_result(article_55_2_applies, supervisory_authority_of(spain)), [cite(eu_reg_2016_679_art_55_2)]).
test(case_bound_seized_is_the_lead) :-
    gdpr_competence_and_lead_authority_profile_for(case_seized_authority_is_the_lead, Profile),
    case_handling_check(Profile, competence_result(seized_authority_is_the_lead, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(case_bound_not_local) :-
    gdpr_competence_and_lead_authority_profile_for(case_not_a_local_case, Profile),
    case_handling_check(Profile, competence_result(not_a_local_case_lead_authority_handles, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1), cite(eu_reg_2016_679_art_56_2)]).
test(case_bound_lead_handles) :-
    gdpr_competence_and_lead_authority_profile_for(case_local_handled_by_the_lead, Profile),
    case_handling_check(Profile, competence_result(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_4)]).
test(case_bound_informing_handles) :-
    gdpr_competence_and_lead_authority_profile_for(case_local_handled_by_the_informing_authority, Profile),
    case_handling_check(Profile, competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france)), [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_5)]).
test(case_bound_awaiting) :-
    gdpr_competence_and_lead_authority_profile_for(case_local_awaiting_the_lead_decision, Profile),
    case_handling_check(Profile, competence_result(local_case_awaiting_the_lead_decision, no_authority_named), [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3)]).
test(interlocutor_bound_is_the_lead) :-
    gdpr_competence_and_lead_authority_profile_for(interlocutor_is_the_lead, Profile),
    interlocutor_check(Profile, competence_result(is_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(status_holds_with_the_verdict_bound) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_status(Profile, lead_authority_of_the_main_or_single_establishment).
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems(_, Problems), All),
    All == [[wrong_type(profile)]].
test(a_partial_list_is_not_an_attribute_list) :-
    Profile = [attribute(gdpr_applies, applies)|_],
    findall(Problems, gdpr_competence_and_lead_authority_input_problems(Profile, Problems), All),
    All == [[wrong_type(profile)]].
test(an_atom_is_not_an_attribute_list) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems(foo, Problems), All),
    All == [[wrong_type(profile)]].
test(a_foreign_element_makes_no_attribute_list) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies), foo], Problems), All),
    All == [[wrong_type(profile)]].
test(an_unbound_element_makes_no_attribute_list) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([_], Problems), All),
    All == [[wrong_type(profile)]].
test(a_compound_key_with_a_variable_makes_no_attribute_list) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(f(_), a)], Problems), All),
    All == [[wrong_type(profile)]].
test(the_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([], Problems), All),
    All == [[]].
test(a_duplicate_key_is_named_once_and_its_values_not_read) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies), attribute(gdpr_applies, norway), attribute(gdpr_applies, applies)], Problems), All),
    All == [[duplicate_key(gdpr_applies)]].
test(unsure_is_wrong_type_for_the_crisp_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(processing_by_body_acting_on_article_6_1_c_or_e, unsure)], Problems),
    Problems == [wrong_type(processing_by_body_acting_on_article_6_1_c_or_e)].
test(unsure_is_well_typed_for_a_judgement_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(substantially_affects_data_subjects_only_in_seized_member_state, unsure)], []).
test(an_eea_state_is_wrong_type_for_a_member_state_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(seized_authority_member_state, norway)], Problems),
    Problems == [wrong_type(seized_authority_member_state)].
test(no_establishment_atom_is_wrong_type_for_the_seized_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(interlocutor_member_state, no_main_or_single_establishment_identified)], Problems),
    Problems == [wrong_type(interlocutor_member_state)].
test(a_status_compound_is_wrong_type_for_the_scope_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, indeterminate([x]))], Problems),
    Problems == [wrong_type(gdpr_applies)].
test(an_unbound_contract_value_is_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(cross_border_processing, _)], Problems),
    Problems == [wrong_type(cross_border_processing)].
test(the_value_of_an_unknown_key_is_never_checked) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(colour, _)], Problems),
    Problems == [unknown_key(colour)].
test(a_number_key_is_unknown_as_given) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(42, x)], Problems),
    Problems == [unknown_key(42)].
test(two_unbound_keys_are_two_unknown_keys) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(FirstKey, a), attribute(SecondKey, b)], Problems),
    Problems = [unknown_key(NamedFirst), unknown_key(NamedSecond)],
    NamedFirst == FirstKey,
    NamedSecond == SecondKey.
test(one_unbound_key_twice_is_one_unknown_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(Key, a), attribute(Key, b)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(an_unknown_key_repeated_is_named_once) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(colour, blue), attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(every_query_reports_input_problems_first) :-
    gdpr_competence_and_lead_authority_profile_for(norway_establishment_profile, Profile),
    lead_authority_check(Profile, input_problems([wrong_type(main_or_single_establishment_member_state)]), []),
    case_handling_check(Profile, input_problems([wrong_type(main_or_single_establishment_member_state)]), []),
    interlocutor_check(Profile, input_problems([wrong_type(main_or_single_establishment_member_state)]), []).
test(a_non_list_profile_gives_the_profile_problem_in_a_query) :-
    findall(Result - Citations, case_handling_check(foo, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].

test(interlocutor_bound_wrong_outcome_rejected, fail) :-
    gdpr_competence_and_lead_authority_profile_for(interlocutor_is_the_lead, Profile),
    interlocutor_check(Profile, competence_result(is_not_the_sole_interlocutor, _), _).
test(every_other_bound_status_is_rejected, fail) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, lead_authority_of_the_main_or_single_establishment),
    gdpr_competence_and_lead_authority_status(Profile, Other).

cp_test_names([lead_bound_in_ireland, lead_bound_scope_does_not_apply, lead_bound_article_55_2, lead_bound_not_cross_border, lead_bound_no_establishment, case_bound_member_state_concerned, case_bound_seized_is_the_lead, case_bound_not_local, case_bound_lead_handles, case_bound_informing_handles, case_bound_awaiting, interlocutor_bound_is_the_lead, status_holds_with_the_verdict_bound, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, a_foreign_element_makes_no_attribute_list, an_unbound_element_makes_no_attribute_list, a_compound_key_with_a_variable_makes_no_attribute_list, the_empty_profile_has_no_problem, a_duplicate_key_is_named_once_and_its_values_not_read, unsure_is_wrong_type_for_the_crisp_key, unsure_is_well_typed_for_a_judgement_key, an_eea_state_is_wrong_type_for_a_member_state_key, no_establishment_atom_is_wrong_type_for_the_seized_key, a_status_compound_is_wrong_type_for_the_scope_key, an_unbound_contract_value_is_wrong_type, the_value_of_an_unknown_key_is_never_checked, a_number_key_is_unknown_as_given, two_unbound_keys_are_two_unknown_keys, one_unbound_key_twice_is_one_unknown_key, an_unknown_key_repeated_is_named_once, every_query_reports_input_problems_first, a_non_list_profile_gives_the_profile_problem_in_a_query]).
cp_test_fail_names([interlocutor_bound_wrong_outcome_rejected, every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
