% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [lead_authority_check/3, case_handling_check/3, interlocutor_check/3, gdpr_competence_and_lead_authority_status/2, gdpr_competence_and_lead_authority_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_status(Profile, lead_authority_of_the_main_or_single_establishment).
test(the_lead_answer_holds_bound) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    lead_authority_check(Profile, competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(the_scope_answer_holds_bound) :-
    gdpr_competence_and_lead_authority_profile_for(scope_not_met, Profile),
    case_handling_check(Profile, competence_result(gdpr_does_not_apply, no_authority_named), []).
test(the_article_55_2_answer_holds_bound) :-
    gdpr_competence_and_lead_authority_profile_for(public_task_processing, Profile),
    case_handling_check(Profile, competence_result(article_55_2_applies, supervisory_authority_of(france)), [cite(eu_reg_2016_679_art_55_2)]).
test(the_article_55_2_lead_answer_names_no_authority) :-
    gdpr_competence_and_lead_authority_profile_for(public_task_processing, Profile),
    lead_authority_check(Profile, competence_result(article_55_2_applies, no_authority_named), [cite(eu_reg_2016_679_art_55_2)]).
test(the_no_establishment_answer_holds_bound) :-
    gdpr_competence_and_lead_authority_profile_for(no_main_establishment, Profile),
    interlocutor_check(Profile, competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named), [cite(eu_reg_2016_679_art_56_6)]).
test(the_seized_lead_answer_holds_bound) :-
    gdpr_competence_and_lead_authority_profile_for(seized_is_lead, Profile),
    case_handling_check(Profile, competence_result(seized_authority_is_the_lead, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(the_awaiting_answer_holds_bound) :-
    gdpr_competence_and_lead_authority_profile_for(local_awaiting, Profile),
    case_handling_check(Profile, competence_result(local_case_awaiting_the_lead_decision, no_authority_named), Citations),
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3)]).
test(the_missing_scope_key_holds_bound) :-
    gdpr_competence_and_lead_authority_profile_for(scope_near_miss_missing, Profile),
    interlocutor_check(Profile, indeterminate([gdpr_applies]), []).
test(the_malformed_profile_holds_bound) :-
    gdpr_competence_and_lead_authority_profile_for(malformed, Profile),
    gdpr_competence_and_lead_authority_input_problems(Profile, [duplicate_key(gdpr_applies), unknown_key(colour)]).
test(an_unbound_profile_is_refused_with_the_result_bound) :-
    lead_authority_check(_, input_problems([wrong_type(profile)]), []).
test(a_partial_list_is_not_an_attribute_list) :-
    case_handling_check([attribute(gdpr_applies, applies)|_], input_problems([wrong_type(profile)]), []).
test(a_non_attribute_item_is_not_an_attribute_list) :-
    interlocutor_check([attribute(gdpr_applies, applies), gdpr_applies], input_problems([wrong_type(profile)]), []).
test(an_unbound_item_is_not_an_attribute_list) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies), _], [wrong_type(profile)]).
test(an_unbound_contract_value_is_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, _)], [wrong_type(gdpr_applies)]).
test(the_value_of_an_unknown_key_is_never_checked) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(colour, _)], [unknown_key(colour)]).
test(a_number_key_is_unknown_as_given) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(7, applies)], [unknown_key(7)]).
test(a_status_compound_is_wrong_type_for_the_scope_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, indeterminate([gdpr_applies]))], [wrong_type(gdpr_applies)]).
test(true_is_wrong_type_for_the_cross_border_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(cross_border_processing, true)], [wrong_type(cross_border_processing)]).
test(an_authority_term_is_wrong_type_for_a_member_state_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(member_state_concerned, supervisory_authority_of(france))], [wrong_type(member_state_concerned)]).
test(a_non_member_state_is_wrong_type_for_the_establishment_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(main_or_single_establishment_member_state, norway)], [wrong_type(main_or_single_establishment_member_state)]).
test(no_establishment_is_well_typed_for_the_establishment_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(main_or_single_establishment_member_state, no_main_or_single_establishment_identified)], []).
test(unsure_is_well_typed_for_a_judgement_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(substantially_affects_data_subjects_only_in_seized_member_state, unsure)], []).
test(an_unknown_lead_decision_is_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(lead_authority_decision, decided)], [wrong_type(lead_authority_decision)]).
test(an_absent_key_is_not_a_problem) :-
    gdpr_competence_and_lead_authority_input_problems([], []).
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(SharedKey, first_value), attribute(SharedKey, second_value)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == SharedKey.
test(a_wrong_type_value_refuses_every_query) :-
    lead_authority_check([attribute(interlocutor_member_state, norway)], input_problems([wrong_type(interlocutor_member_state)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, lead_authority_of_the_main_or_single_establishment),
    gdpr_competence_and_lead_authority_status(Profile, Other).
test(a_well_formed_profile_is_not_refused, fail) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    lead_authority_check(Profile, input_problems(_), _).

cp_test_names([status_holds_with_the_verdict_bound, the_lead_answer_holds_bound, the_scope_answer_holds_bound, the_article_55_2_answer_holds_bound, the_article_55_2_lead_answer_names_no_authority, the_no_establishment_answer_holds_bound, the_seized_lead_answer_holds_bound, the_awaiting_answer_holds_bound, the_missing_scope_key_holds_bound, the_malformed_profile_holds_bound, an_unbound_profile_is_refused_with_the_result_bound, a_partial_list_is_not_an_attribute_list, a_non_attribute_item_is_not_an_attribute_list, an_unbound_item_is_not_an_attribute_list, an_unbound_contract_value_is_wrong_type, the_value_of_an_unknown_key_is_never_checked, a_number_key_is_unknown_as_given, a_status_compound_is_wrong_type_for_the_scope_key, true_is_wrong_type_for_the_cross_border_key, an_authority_term_is_wrong_type_for_a_member_state_key, a_non_member_state_is_wrong_type_for_the_establishment_key, no_establishment_is_well_typed_for_the_establishment_key, unsure_is_well_typed_for_a_judgement_key, an_unknown_lead_decision_is_wrong_type, an_absent_key_is_not_a_problem, the_same_unbound_key_twice_is_one_unknown_key, a_wrong_type_value_refuses_every_query]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_well_formed_profile_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
