% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_gdpr_representation_and_suspension, [mandated_representation/5, representation_without_mandate/5, court_contact_duty/3, court_suspension_option/3, court_declining_jurisdiction_option/4, gdpr_representation_and_suspension_status/2, gdpr_representation_and_suspension_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_fixtures, [gdpr_representation_and_suspension_profile_for/2]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_kernel, [gdpr_representation_and_suspension_input_problems/2]).

test(status_holds_with_the_verdict_bound) :-
    gdpr_representation_and_suspension_profile_for(mandate_complaint_full, Profile),
    gdpr_representation_and_suspension_status(mandated_representation(Profile, lodge_complaint_under_article_77), may_act_on_mandate).
test(mandated_compensation_bound_with_its_basis) :-
    gdpr_representation_and_suspension_profile_for(mandate_compensation_law_attested_true, Profile),
    member(attribute(member_state_law_provides_for_mandated_compensation_claims, Attested), Profile),
    mandated_representation(Profile, receive_compensation_under_article_82, may_act_on_mandate, [outside_fact(member_state_law_provides_for_mandated_compensation_claims, Attested)], [cite(eu_reg_2016_679_art_80_1)]).
test(mandated_complaint_bound_has_an_empty_basis) :-
    gdpr_representation_and_suspension_profile_for(mandate_compensation_law_attested_true, Profile),
    mandated_representation(Profile, lodge_complaint_under_article_77, may_act_on_mandate, [], [cite(eu_reg_2016_679_art_80_1)]).
test(without_mandate_bound_refusal_for_compensation) :-
    representation_without_mandate([attribute(body_is_not_for_profit, false)], receive_compensation_under_article_82, may_not_act_without_mandate, [], [cite(eu_reg_2016_679_art_80_2)]).
test(without_mandate_bound_positive_with_its_basis) :-
    gdpr_representation_and_suspension_profile_for(without_mandate_complaint_full, Profile),
    member(attribute(member_state_law_provides_for_the_action_without_mandate, Attested), Profile),
    representation_without_mandate(Profile, exercise_rights_under_article_78, may_act_without_mandate, [outside_fact(member_state_law_provides_for_the_action_without_mandate, Attested)], [cite(eu_reg_2016_679_art_80_2)]).
test(contact_duty_bound) :-
    gdpr_representation_and_suspension_profile_for(contact_information_only, Profile),
    court_contact_duty(Profile, contact_duty_applies, [cite(eu_reg_2016_679_art_81_1)]).
test(suspension_bound) :-
    gdpr_representation_and_suspension_profile_for(suspension_later_court, Profile),
    court_suspension_option(Profile, may_suspend_proceedings, [cite(eu_reg_2016_679_art_81_2)]).
test(declining_bound_with_both_statements_in_the_basis) :-
    gdpr_representation_and_suspension_profile_for(declining_full_competence_not_read, Profile),
    member(attribute(court_first_seized_has_jurisdiction_over_the_actions, Jurisdiction), Profile),
    member(attribute(law_of_court_first_seized_permits_consolidation, Consolidation), Profile),
    court_declining_jurisdiction_option(Profile, may_decline_jurisdiction, [outside_fact(court_first_seized_has_jurisdiction_over_the_actions, Jurisdiction), outside_fact(law_of_court_first_seized_permits_consolidation, Consolidation)], [cite(eu_reg_2016_679_art_81_3)]).
test(a_well_formed_empty_profile_has_no_problem) :-
    gdpr_representation_and_suspension_input_problems([], []).
test(an_unbound_profile_is_wrong_type_profile) :-
    court_contact_duty(_, input_problems([wrong_type(profile)]), []).
test(a_partial_list_is_wrong_type_profile) :-
    court_contact_duty([attribute(court_is_competent_court, true)|_], input_problems([wrong_type(profile)]), []).
test(a_number_is_wrong_type_profile) :-
    court_suspension_option(42, input_problems([wrong_type(profile)]), []).
test(a_list_with_a_foreign_element_is_wrong_type_profile_alone) :-
    court_declining_jurisdiction_option([attribute(court_is_competent_court, maybe), foreign], input_problems([wrong_type(profile)]), [], []).
test(a_list_with_an_unbound_element_is_wrong_type_profile) :-
    gdpr_representation_and_suspension_input_problems([attribute(court_is_competent_court, true), _], [wrong_type(profile)]).
test(an_unbound_value_is_wrong_type) :-
    court_contact_duty([attribute(court_is_competent_court, _)], input_problems([wrong_type(court_is_competent_court)]), []).
test(an_unbound_key_is_named_as_given) :-
    court_contact_duty([attribute(Key, true)], input_problems([unknown_key(Named)]), []),
    Named == Key.
test(two_different_unbound_keys_are_two_unknown_keys) :-
    gdpr_representation_and_suspension_input_problems([attribute(First, true), attribute(Second, true), attribute(First, false)], Problems),
    Problems = [unknown_key(NamedFirst), unknown_key(NamedSecond)],
    NamedFirst == First,
    NamedSecond == Second.
test(a_number_key_is_an_unknown_key) :-
    gdpr_representation_and_suspension_input_problems([attribute(7, true)], [unknown_key(7)]).
test(unknown_keys_in_order_of_first_occurrence_each_once) :-
    gdpr_representation_and_suspension_input_problems([attribute(alpha, true), attribute(beta, true), attribute(alpha, false)], [unknown_key(alpha), unknown_key(beta)]).
test(duplicate_then_wrong_type_in_contract_order) :-
    gdpr_representation_and_suspension_input_problems([attribute(court_is_competent_court, maybe), attribute(body_is_not_for_profit, true), attribute(body_is_not_for_profit, true)], [duplicate_key(body_is_not_for_profit), wrong_type(court_is_competent_court)]).
test(a_duplicate_key_is_never_also_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(court_is_competent_court, maybe), attribute(court_is_competent_court, other)], [duplicate_key(court_is_competent_court)]).
test(contract_problems_come_before_unknown_keys) :-
    gdpr_representation_and_suspension_input_problems([attribute(alpha, true), attribute(court_is_competent_court, unsure)], [wrong_type(court_is_competent_court), unknown_key(alpha)]).
test(unsure_for_a_crisp_key_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(data_subject_mandated_the_body, unsure)], [wrong_type(data_subject_mandated_the_body)]).
test(unsure_for_a_judgement_key_is_well_typed) :-
    gdpr_representation_and_suspension_input_problems([attribute(other_proceedings_concern_same_subject_matter, unsure)], []).
test(an_attested_term_for_a_judgement_key_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(body_statutory_objectives_in_public_interest, attested(true, attestation(host, moment, reason, none)))], [wrong_type(body_statutory_objectives_in_public_interest)]).
test(a_bare_value_for_an_outside_fact_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(court_first_seized_has_jurisdiction_over_the_actions, false)], [wrong_type(court_first_seized_has_jurisdiction_over_the_actions)]).
test(an_attestation_with_an_unbound_argument_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(court_first_seized_has_jurisdiction_over_the_actions, attested(true, attestation(host, _, reason, none)))], [wrong_type(court_first_seized_has_jurisdiction_over_the_actions)]).
test(an_attestation_with_three_arguments_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(member_state_law_provides_for_the_action_without_mandate, attested(true, attestation(host, moment, reason)))], [wrong_type(member_state_law_provides_for_the_action_without_mandate)]).
test(evidence_of_any_ground_form_is_accepted) :-
    gdpr_representation_and_suspension_input_problems([attribute(law_of_court_first_seized_permits_consolidation, attested(true, attestation(host, moment, reason, url(location, retrieved))))], []).
test(an_unread_key_of_the_wrong_type_is_still_a_problem) :-
    court_contact_duty([attribute(party_applied_for_court_to_decline_jurisdiction, maybe)], input_problems([wrong_type(party_applied_for_court_to_decline_jurisdiction)]), []).
test(a_number_action_is_wrong_type_action) :-
    mandated_representation([], 7, input_problems([wrong_type(action)]), [], []).
test(an_unbound_action_is_never_enumerated) :-
    findall(Result, representation_without_mandate([], _, Result, _, _), Results),
    Results == [input_problems([wrong_type(action)])].
test(the_action_problem_comes_after_the_profile_problems) :-
    mandated_representation([attribute(beta, true)], appeal, input_problems([unknown_key(beta), wrong_type(action)]), [], []).

test(every_other_bound_status_is_rejected, fail) :-
    gdpr_representation_and_suspension_profile_for(mandate_complaint_full, Profile),
    gdpr_representation_and_suspension_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, may_act_on_mandate),
    gdpr_representation_and_suspension_status(mandated_representation(Profile, lodge_complaint_under_article_77), Other).

cp_test_names([status_holds_with_the_verdict_bound, mandated_compensation_bound_with_its_basis, mandated_complaint_bound_has_an_empty_basis, without_mandate_bound_refusal_for_compensation, without_mandate_bound_positive_with_its_basis, contact_duty_bound, suspension_bound, declining_bound_with_both_statements_in_the_basis, a_well_formed_empty_profile_has_no_problem, an_unbound_profile_is_wrong_type_profile, a_partial_list_is_wrong_type_profile, a_number_is_wrong_type_profile, a_list_with_a_foreign_element_is_wrong_type_profile_alone, a_list_with_an_unbound_element_is_wrong_type_profile, an_unbound_value_is_wrong_type, an_unbound_key_is_named_as_given, two_different_unbound_keys_are_two_unknown_keys, a_number_key_is_an_unknown_key, unknown_keys_in_order_of_first_occurrence_each_once, duplicate_then_wrong_type_in_contract_order, a_duplicate_key_is_never_also_wrong_type, contract_problems_come_before_unknown_keys, unsure_for_a_crisp_key_is_wrong_type, unsure_for_a_judgement_key_is_well_typed, an_attested_term_for_a_judgement_key_is_wrong_type, a_bare_value_for_an_outside_fact_is_wrong_type, an_attestation_with_an_unbound_argument_is_wrong_type, an_attestation_with_three_arguments_is_wrong_type, evidence_of_any_ground_form_is_accepted, an_unread_key_of_the_wrong_type_is_still_a_problem, a_number_action_is_wrong_type_action, an_unbound_action_is_never_enumerated, the_action_problem_comes_after_the_profile_problems]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
