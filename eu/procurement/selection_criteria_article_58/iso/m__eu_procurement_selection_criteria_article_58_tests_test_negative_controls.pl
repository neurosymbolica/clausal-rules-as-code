% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [selection_criteria_article_58_status/2, selection_criteria_article_58_status_values/1, requirement_permission/5, requirement_fulfilment/5, requirement_standing/5, selection_qualification_verdict/4, selection_checklist/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_fixtures, [selection_criteria_article_58_profile_for/2]).

instance_of(Subject, RequirementKind, Profile) :-
    selection_criteria_article_58_profile_for(Subject, [requirement(RequirementKind, Profile)]).

subject_permission(Subject, Result, Basis) :-
    instance_of(Subject, RequirementKind, Profile),
    requirement_permission(Profile, RequirementKind, Result, Basis, _).

subject_status(Subject, Status) :-
    selection_criteria_article_58_profile_for(Subject, Requirements),
    selection_criteria_article_58_status(Requirements, Status).

general_profile(Appropriate, Related, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, Appropriate), attribute(related_and_proportionate_to_subject_matter, Related), attribute(operator_meets_requirement, true)]).

ratio_profile(Transparent, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(ratio_methods_and_criteria_specified, true), attribute(ratio_methods_and_criteria_transparent_objective_non_discriminatory, Transparent)]).

test(the_status_table_has_a_near_miss_atom) :-
    selection_criteria_article_58_status_values(StatusValues),
    StatusValues = [_, _|_].
test(outside_criterion_is_not_permitted) :-
    subject_permission(outside_paragraphs_criterion, not_permitted, [criterion_outside_paragraphs_2_to_4]).
test(outside_criterion_control_register_is_permitted) :-
    subject_permission(register_met, permitted, [all_conditions_met]).
test(services_authorisation_needed_is_permitted) :-
    subject_permission(services_authorisation_needed, permitted, [all_conditions_met]).
test(services_authorisation_not_needed_is_refused) :-
    subject_permission(services_authorisation_not_needed, not_permitted, [outside_services_authorisation_rule]).
test(notice_not_indicated_is_refused) :-
    subject_permission(register_not_indicated, not_permitted, [not_indicated_in_contract_notice_or_invitation]).
test(appropriate_and_related_is_permitted) :-
    general_profile(true, true, Profile),
    requirement_permission(Profile, professional_risk_indemnity_insurance, permitted, [all_conditions_met], _).
test(not_appropriate_is_refused) :-
    general_profile(false, true, Profile),
    requirement_permission(Profile, professional_risk_indemnity_insurance, not_permitted, [not_appropriate_to_ensure_capacity], _).
test(not_related_is_refused) :-
    general_profile(true, false, Profile),
    requirement_permission(Profile, other_economic_and_financial_standing, not_permitted, [not_related_and_proportionate_to_subject_matter], _).
test(the_first_failing_condition_names_the_basis) :-
    general_profile(false, false, Profile),
    requirement_permission(Profile, other_economic_and_financial_standing, not_permitted, [not_appropriate_to_ensure_capacity], _).
test(turnover_at_two_times_is_permitted) :-
    subject_permission(turnover_at_ceiling, permitted, [all_conditions_met]).
test(turnover_one_cent_over_is_refused) :-
    subject_permission(turnover_one_cent_over_not_justified, not_permitted, [turnover_excess_not_duly_justified]).
test(turnover_over_justified_with_reasons_is_permitted) :-
    subject_permission(turnover_over_justified_with_reasons, permitted, [all_conditions_met]).
test(turnover_over_without_reasons_is_refused) :-
    subject_permission(turnover_over_reasons_not_indicated, not_permitted, [turnover_main_reasons_not_indicated]).
test(turnover_zero_is_permitted) :-
    subject_permission(turnover_zero, permitted, [all_conditions_met]).
test(turnover_one_cent_against_zero_reference_is_refused) :-
    subject_permission(turnover_one_cent_over_zero_reference, not_permitted, [turnover_excess_not_duly_justified]).
test(ratio_methods_specified_is_permitted) :-
    subject_permission(ratio_methods_specified, permitted, [all_conditions_met]).
test(ratio_methods_not_specified_is_refused) :-
    subject_permission(ratio_methods_not_specified, not_permitted, [ratio_methods_and_criteria_not_specified]).
test(ratio_methods_not_transparent_is_refused) :-
    ratio_profile(false, Profile),
    requirement_permission(Profile, financial_ratio, not_permitted, [ratio_methods_and_criteria_not_transparent_objective_non_discriminatory], _).
test(ratio_methods_transparent_is_permitted) :-
    ratio_profile(true, Profile),
    requirement_permission(Profile, financial_ratio, permitted, [all_conditions_met], _).
test(missing_notice_is_indeterminate) :-
    subject_permission(register_notice_absent, indeterminate([indicated_in_contract_notice_or_invitation]), []).
test(unsure_appropriate_is_referred) :-
    subject_permission(register_appropriate_unsure, needs_legal_review(open_textured(appropriate_to_ensure_capacity, _), _), []).
test(met_requirement_is_met) :-
    instance_of(register_met, professional_register, Profile),
    requirement_fulfilment(Profile, professional_register, met, [requirement_found_met], _).
test(not_met_requirement_is_not_met) :-
    instance_of(register_not_met, professional_register, Profile),
    requirement_fulfilment(Profile, professional_register, not_met, [requirement_found_not_met], _).
test(conflict_may_be_found_not_met) :-
    instance_of(experience_conflict_established, experience_references, Profile),
    requirement_fulfilment(Profile, experience_references, may_be_found_not_met, [conflicting_interests_found], _).
test(no_conflict_is_met) :-
    instance_of(experience_no_conflict, experience_references, Profile),
    requirement_fulfilment(Profile, experience_references, met, [requirement_found_met], _).
test(a_conflict_outside_paragraph_four_changes_nothing) :-
    requirement_fulfilment([attribute(operator_meets_requirement, true), attribute(conflicting_interests_established, true)], professional_register, met, [requirement_found_met], _).
test(a_refused_requirement_stands_not_permitted_whatever_the_operator) :-
    instance_of(register_not_indicated, professional_register, Profile),
    requirement_standing(Profile, professional_register, not_permitted, [not_indicated_in_contract_notice_or_invitation], _).
test(ranked_not_met_first_is_not_qualified) :-
    subject_status(ranked_not_met_first, not_qualified).
test(ranked_conflict_over_not_permitted_may_be_found) :-
    subject_status(ranked_conflict_over_not_permitted, may_be_found_not_qualified).
test(an_outside_criterion_alone_depends_on_a_requirement_not_permitted) :-
    subject_status(outside_paragraphs_criterion, depends_on_requirement_not_permitted).
test(the_empty_list_is_qualified) :-
    subject_status(no_requirements, qualified).
test(the_empty_list_names_no_deciding_requirement) :-
    selection_qualification_verdict([], qualified, no_requirement, []).
test(a_badly_typed_instance_gives_input_problems) :-
    selection_criteria_article_58_profile_for(register_badly_typed, Requirements),
    selection_checklist(Requirements, input_problems([requirement_problems(1, [wrong_type(indicated_in_contract_notice_or_invitation)])])).
test(the_well_typed_control_gets_rows) :-
    selection_criteria_article_58_profile_for(register_met, Requirements),
    selection_checklist(Requirements, [row(1, professional_register, _, _, _)]).

test(outside_criterion_is_never_permitted, fail) :-
    subject_permission(outside_paragraphs_criterion, permitted, _).
test(services_authorisation_not_needed_is_not_permitted, fail) :-
    subject_permission(services_authorisation_not_needed, permitted, _).
test(notice_not_indicated_is_not_permitted, fail) :-
    subject_permission(register_not_indicated, permitted, _).
test(not_appropriate_is_not_permitted, fail) :-
    general_profile(false, true, Profile),
    requirement_permission(Profile, professional_risk_indemnity_insurance, permitted, _, _).
test(the_later_failing_condition_does_not_name_the_basis, fail) :-
    general_profile(false, false, Profile),
    requirement_permission(Profile, other_economic_and_financial_standing, not_permitted, [not_related_and_proportionate_to_subject_matter], _).
test(turnover_one_cent_over_is_not_permitted, fail) :-
    subject_permission(turnover_one_cent_over_not_justified, permitted, _).
test(turnover_over_without_reasons_is_not_permitted, fail) :-
    subject_permission(turnover_over_reasons_not_indicated, permitted, _).
test(turnover_one_cent_against_zero_reference_is_not_permitted, fail) :-
    subject_permission(turnover_one_cent_over_zero_reference, permitted, _).
test(ratio_methods_not_specified_is_not_permitted, fail) :-
    subject_permission(ratio_methods_not_specified, permitted, _).
test(missing_notice_is_never_read_as_false, fail) :-
    subject_permission(register_notice_absent, not_permitted, _).
test(unsure_appropriate_is_never_permitted, fail) :-
    subject_permission(register_appropriate_unsure, permitted, _).
test(not_met_requirement_is_never_met, fail) :-
    instance_of(register_not_met, professional_register, Profile),
    requirement_fulfilment(Profile, professional_register, met, _, _).
test(a_conflict_is_never_a_finding_of_not_met, fail) :-
    instance_of(experience_conflict_established, experience_references, Profile),
    requirement_fulfilment(Profile, experience_references, not_met, _, _).
test(a_refused_requirement_never_stands_met, fail) :-
    instance_of(register_not_indicated, professional_register, Profile),
    requirement_standing(Profile, professional_register, met, _, _).
test(ranked_not_met_first_is_not_merely_may_be_found, fail) :-
    subject_status(ranked_not_met_first, may_be_found_not_qualified).
test(ranked_conflict_does_not_rest_on_not_permitted, fail) :-
    subject_status(ranked_conflict_over_not_permitted, depends_on_requirement_not_permitted).
test(the_well_typed_control_gives_no_input_problems, fail) :-
    selection_criteria_article_58_profile_for(register_met, Requirements),
    selection_checklist(Requirements, input_problems(_)).

cp_test_names([the_status_table_has_a_near_miss_atom, outside_criterion_is_not_permitted, outside_criterion_control_register_is_permitted, services_authorisation_needed_is_permitted, services_authorisation_not_needed_is_refused, notice_not_indicated_is_refused, appropriate_and_related_is_permitted, not_appropriate_is_refused, not_related_is_refused, the_first_failing_condition_names_the_basis, turnover_at_two_times_is_permitted, turnover_one_cent_over_is_refused, turnover_over_justified_with_reasons_is_permitted, turnover_over_without_reasons_is_refused, turnover_zero_is_permitted, turnover_one_cent_against_zero_reference_is_refused, ratio_methods_specified_is_permitted, ratio_methods_not_specified_is_refused, ratio_methods_not_transparent_is_refused, ratio_methods_transparent_is_permitted, missing_notice_is_indeterminate, unsure_appropriate_is_referred, met_requirement_is_met, not_met_requirement_is_not_met, conflict_may_be_found_not_met, no_conflict_is_met, a_conflict_outside_paragraph_four_changes_nothing, a_refused_requirement_stands_not_permitted_whatever_the_operator, ranked_not_met_first_is_not_qualified, ranked_conflict_over_not_permitted_may_be_found, an_outside_criterion_alone_depends_on_a_requirement_not_permitted, the_empty_list_is_qualified, the_empty_list_names_no_deciding_requirement, a_badly_typed_instance_gives_input_problems, the_well_typed_control_gets_rows]).
cp_test_fail_names([outside_criterion_is_never_permitted, services_authorisation_not_needed_is_not_permitted, notice_not_indicated_is_not_permitted, not_appropriate_is_not_permitted, the_later_failing_condition_does_not_name_the_basis, turnover_one_cent_over_is_not_permitted, turnover_over_without_reasons_is_not_permitted, turnover_one_cent_against_zero_reference_is_not_permitted, ratio_methods_not_specified_is_not_permitted, missing_notice_is_never_read_as_false, unsure_appropriate_is_never_permitted, not_met_requirement_is_never_met, a_conflict_is_never_a_finding_of_not_met, a_refused_requirement_never_stands_met, ranked_not_met_first_is_not_merely_may_be_found, ranked_conflict_does_not_rest_on_not_permitted, the_well_typed_control_gives_no_input_problems]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
