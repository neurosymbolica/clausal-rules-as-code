% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [selection_criteria_article_58_status/2, selection_criteria_article_58_status_values/1, requirement_permission/5, requirement_fulfilment/5, requirement_standing/5, selection_permission_verdict/4, selection_qualification_verdict/4]).
:- use_module(m__eu_procurement_selection_criteria_article_58_kernel, [selection_criteria_article_58_input_problems/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_fixtures, [selection_criteria_article_58_profile_for/2]).

instance_of(Subject, RequirementKind, Profile) :-
    selection_criteria_article_58_profile_for(Subject, [requirement(RequirementKind, Profile)]).

turnover_citations([cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_b), cite(eu_dir_2014_24_art_58_3), cite(eu_dir_2014_24_art_58_5)]).

register_citations([cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_a), cite(eu_dir_2014_24_art_58_2), cite(eu_dir_2014_24_art_58_5)]).

test(register_met_status_holds_when_bound) :-
    selection_criteria_article_58_profile_for(register_met, Requirements),
    selection_criteria_article_58_status(Requirements, qualified).
test(register_not_met_status_holds_when_bound) :-
    selection_criteria_article_58_profile_for(register_not_met, Requirements),
    selection_criteria_article_58_status(Requirements, not_qualified).
test(outside_criterion_bound) :-
    instance_of(outside_paragraphs_criterion, outside_paragraphs_2_to_4, Profile),
    requirement_permission(Profile, outside_paragraphs_2_to_4, not_permitted, [criterion_outside_paragraphs_2_to_4], [cite(eu_dir_2014_24_art_58_1)]).
test(not_indicated_bound) :-
    instance_of(register_not_indicated, professional_register, Profile),
    register_citations(Citations),
    requirement_permission(Profile, professional_register, not_permitted, [not_indicated_in_contract_notice_or_invitation], Citations).
test(services_rule_bound) :-
    instance_of(services_authorisation_not_needed, services_authorisation_or_membership, Profile),
    requirement_permission(Profile, services_authorisation_or_membership, not_permitted, [outside_services_authorisation_rule], _).
test(turnover_not_justified_bound) :-
    instance_of(turnover_one_cent_over_not_justified, minimum_yearly_turnover, Profile),
    turnover_citations(Citations),
    requirement_permission(Profile, minimum_yearly_turnover, not_permitted, [turnover_excess_not_duly_justified], Citations).
test(turnover_reasons_bound) :-
    instance_of(turnover_over_reasons_not_indicated, minimum_yearly_turnover, Profile),
    requirement_permission(Profile, minimum_yearly_turnover, not_permitted, [turnover_main_reasons_not_indicated], _).
test(turnover_at_ceiling_bound) :-
    instance_of(turnover_at_ceiling, minimum_yearly_turnover, Profile),
    requirement_permission(Profile, minimum_yearly_turnover, permitted, [all_conditions_met], _).
test(ratio_not_specified_bound) :-
    instance_of(ratio_methods_not_specified, financial_ratio, Profile),
    requirement_permission(Profile, financial_ratio, not_permitted, [ratio_methods_and_criteria_not_specified], _).
test(missing_notice_bound) :-
    instance_of(register_notice_absent, professional_register, Profile),
    requirement_permission(Profile, professional_register, indeterminate([indicated_in_contract_notice_or_invitation]), [], []).
test(unsure_appropriate_bound) :-
    instance_of(register_appropriate_unsure, professional_register, Profile),
    requirement_permission(Profile, professional_register, needs_legal_review(open_textured(appropriate_to_ensure_capacity, cite(eu_dir_2014_24_art_58_1)), [inputs_relied_on([appropriate_to_ensure_capacity - unsure, related_and_proportionate_to_subject_matter - true])]), [], []).
test(conflict_of_interests_bound) :-
    instance_of(experience_conflict_established, experience_references, Profile),
    requirement_fulfilment(Profile, experience_references, may_be_found_not_met, [conflicting_interests_found], _).
test(not_met_standing_bound) :-
    instance_of(register_not_met, professional_register, Profile),
    register_citations(Citations),
    requirement_standing(Profile, professional_register, not_met, [requirement_found_not_met], Citations).
test(not_permitted_standing_bound) :-
    instance_of(services_authorisation_not_needed, services_authorisation_or_membership, Profile),
    requirement_standing(Profile, services_authorisation_or_membership, not_permitted, [outside_services_authorisation_rule], _).
test(permission_verdict_bound_with_its_deciding_instance) :-
    selection_criteria_article_58_profile_for(register_not_indicated, Requirements),
    register_citations(Citations),
    selection_permission_verdict(Requirements, not_permitted, requirement_at(1, professional_register), Citations).
test(qualification_verdict_bound_with_its_deciding_instance) :-
    selection_criteria_article_58_profile_for(experience_conflict_established, Requirements),
    selection_qualification_verdict(Requirements, may_be_found_not_qualified, requirement_at(1, experience_references), _).
test(a_well_formed_profile_has_no_problem) :-
    instance_of(register_met, professional_register, Profile),
    selection_criteria_article_58_input_problems(Profile, []).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    selection_criteria_article_58_input_problems([attribute(conflicting_interests_established, unsure)], [wrong_type(conflicting_interests_established)]).
test(a_negative_number_is_wrong_type) :-
    selection_criteria_article_58_input_problems([attribute(required_minimum_yearly_turnover_euro_cents, -1)], [wrong_type(required_minimum_yearly_turnover_euro_cents)]).
test(a_duplicate_key_is_named_once_and_not_typed) :-
    selection_criteria_article_58_input_problems([attribute(operator_meets_requirement, true), attribute(operator_meets_requirement, maybe)], [duplicate_key(operator_meets_requirement)]).
test(contract_problems_come_before_unknown_keys) :-
    selection_criteria_article_58_input_problems([attribute(colour, red), attribute(operator_meets_requirement, maybe), attribute(colour, blue)], [wrong_type(operator_meets_requirement), unknown_key(colour)]).
test(an_unbound_profile_is_wrong_type) :-
    selection_criteria_article_58_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_wrong_type) :-
    selection_criteria_article_58_input_problems([attribute(operator_meets_requirement, true)|_], [wrong_type(profile)]).
test(a_non_attribute_element_is_wrong_type) :-
    selection_criteria_article_58_input_problems([attribute(operator_meets_requirement, true), something], [wrong_type(profile)]).
test(an_unbound_value_is_wrong_type) :-
    selection_criteria_article_58_input_problems([attribute(operator_meets_requirement, _)], [wrong_type(operator_meets_requirement)]).
test(an_unbound_key_is_unknown_as_given) :-
    Profile = [attribute(GivenKey, true)],
    selection_criteria_article_58_input_problems(Profile, [unknown_key(NamedKey)]),
    NamedKey == GivenKey.
test(an_unknown_kind_follows_the_profile_problems) :-
    requirement_permission(not_a_profile, unknown_kind_of_requirement, input_problems([wrong_type(profile), wrong_type(kind)]), [], []).

test(register_met_rejects_every_other_bound_status, fail) :-
    selection_criteria_article_58_profile_for(register_met, Requirements),
    selection_criteria_article_58_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, qualified),
    selection_criteria_article_58_status(Requirements, Other).

cp_test_names([register_met_status_holds_when_bound, register_not_met_status_holds_when_bound, outside_criterion_bound, not_indicated_bound, services_rule_bound, turnover_not_justified_bound, turnover_reasons_bound, turnover_at_ceiling_bound, ratio_not_specified_bound, missing_notice_bound, unsure_appropriate_bound, conflict_of_interests_bound, not_met_standing_bound, not_permitted_standing_bound, permission_verdict_bound_with_its_deciding_instance, qualification_verdict_bound_with_its_deciding_instance, a_well_formed_profile_has_no_problem, a_crisp_key_given_unsure_is_wrong_type, a_negative_number_is_wrong_type, a_duplicate_key_is_named_once_and_not_typed, contract_problems_come_before_unknown_keys, an_unbound_profile_is_wrong_type, a_partial_list_is_wrong_type, a_non_attribute_element_is_wrong_type, an_unbound_value_is_wrong_type, an_unbound_key_is_unknown_as_given, an_unknown_kind_follows_the_profile_problems]).
cp_test_fail_names([register_met_rejects_every_other_bound_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
