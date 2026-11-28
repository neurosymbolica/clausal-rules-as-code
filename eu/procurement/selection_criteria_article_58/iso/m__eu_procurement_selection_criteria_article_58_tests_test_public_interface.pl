% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [decide_selection_criteria_article_58/2, selection_criteria_article_58_status/2, selection_criteria_article_58_checklist/2, selection_criteria_article_58_decision_resolvable/1, selection_criteria_article_58_status_values/1, requirement_permission/5, requirement_fulfilment/5, requirement_standing/5, selection_permission_verdict/4, selection_qualification_verdict/4, selection_checklist/2, not_indicated_in_contract_notice_or_invitation/0, not_appropriate_to_ensure_capacity/0, not_related_and_proportionate_to_subject_matter/0, ratio_methods_and_criteria_not_transparent_objective_non_discriminatory/0]).
:- use_module(m__eu_procurement_selection_criteria_article_58_fixtures, [selection_criteria_article_58_subject/1, selection_criteria_article_58_profile_for/2, selection_criteria_article_58_assess/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_kernel, [selection_criteria_article_58_input_problems/2]).

status_of(Subject, Status) :-
    selection_criteria_article_58_assess(Subject, selection_criteria_article_58_verdict(Status, _Citations)).

single_verdict(Subject) :-
    findall(Result, selection_criteria_article_58_assess(Subject, Result), Results),
    length(Results, 1).

nonempty_checklist(Subject) :-
    selection_criteria_article_58_profile_for(Subject, Requirements),
    selection_criteria_article_58_checklist(Requirements, [_FirstItem|_OtherItems]).

single_instance(Subject, Kind, Profile) :-
    selection_criteria_article_58_profile_for(Subject, [requirement(Kind, Profile)]).

test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, selection_criteria_article_58_subject(Subject), Subjects),
    maplist(single_verdict, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, selection_criteria_article_58_subject(Subject), Subjects),
    maplist(selection_criteria_article_58_decision_resolvable, Subjects).
test(the_status_values_are_the_four_qualification_verdicts) :-
    selection_criteria_article_58_status_values([qualified, not_qualified, may_be_found_not_qualified, depends_on_requirement_not_permitted]).
test(register_met_is_qualified) :-
    status_of(register_met, qualified).
test(register_not_met_is_not_qualified) :-
    status_of(register_not_met, not_qualified).
test(register_notice_absent_asks_for_the_notice) :-
    status_of(register_notice_absent, indeterminate([indicated_in_contract_notice_or_invitation])).
test(register_not_indicated_depends_on_a_requirement_not_permitted) :-
    status_of(register_not_indicated, depends_on_requirement_not_permitted).
test(register_appropriate_unsure_is_referred) :-
    status_of(register_appropriate_unsure, needs_legal_review(open_textured(appropriate_to_ensure_capacity, cite(eu_dir_2014_24_art_58_1)), [inputs_relied_on([appropriate_to_ensure_capacity - unsure, related_and_proportionate_to_subject_matter - true, operator_meets_requirement - true])])).
test(register_badly_typed_has_input_problems) :-
    status_of(register_badly_typed, input_problems([requirement_problems(1, [wrong_type(indicated_in_contract_notice_or_invitation)])])).
test(turnover_at_ceiling_is_qualified) :-
    status_of(turnover_at_ceiling, qualified).
test(turnover_one_cent_over_depends_on_a_requirement_not_permitted) :-
    status_of(turnover_one_cent_over_not_justified, depends_on_requirement_not_permitted).
test(turnover_over_justified_with_reasons_is_qualified) :-
    status_of(turnover_over_justified_with_reasons, qualified).
test(turnover_over_reasons_not_indicated_depends_on_a_requirement_not_permitted) :-
    status_of(turnover_over_reasons_not_indicated, depends_on_requirement_not_permitted).
test(turnover_zero_is_qualified) :-
    status_of(turnover_zero, qualified).
test(turnover_one_cent_over_zero_reference_depends_on_a_requirement_not_permitted) :-
    status_of(turnover_one_cent_over_zero_reference, depends_on_requirement_not_permitted).
test(services_authorisation_needed_is_qualified) :-
    status_of(services_authorisation_needed, qualified).
test(services_authorisation_not_needed_depends_on_a_requirement_not_permitted) :-
    status_of(services_authorisation_not_needed, depends_on_requirement_not_permitted).
test(ratio_methods_specified_is_qualified) :-
    status_of(ratio_methods_specified, qualified).
test(ratio_methods_not_specified_depends_on_a_requirement_not_permitted) :-
    status_of(ratio_methods_not_specified, depends_on_requirement_not_permitted).
test(experience_conflict_may_be_found_not_qualified) :-
    status_of(experience_conflict_established, may_be_found_not_qualified).
test(experience_no_conflict_is_qualified) :-
    status_of(experience_no_conflict, qualified).
test(outside_paragraphs_criterion_depends_on_a_requirement_not_permitted) :-
    status_of(outside_paragraphs_criterion, depends_on_requirement_not_permitted).
test(no_requirements_is_qualified) :-
    status_of(no_requirements, qualified).
test(ranked_not_met_first_is_not_qualified) :-
    status_of(ranked_not_met_first, not_qualified).
test(ranked_conflict_over_not_permitted_may_be_found_not_qualified) :-
    status_of(ranked_conflict_over_not_permitted, may_be_found_not_qualified).
test(the_status_projection_matches_the_decision) :-
    selection_criteria_article_58_profile_for(register_not_met, Requirements),
    selection_criteria_article_58_status(Requirements, not_qualified).
test(every_declared_subject_has_a_nonempty_checklist) :-
    findall(Subject, (selection_criteria_article_58_subject(Subject), Subject \== no_requirements), Subjects),
    maplist(nonempty_checklist, Subjects).
test(no_requirements_has_an_empty_checklist) :-
    selection_criteria_article_58_profile_for(no_requirements, Requirements),
    selection_checklist(Requirements, []).
test(the_checklist_row_of_a_requirement_not_met) :-
    selection_criteria_article_58_profile_for(register_not_met, Requirements),
    selection_checklist(Requirements, [row(1, professional_register, answer(permitted, [all_conditions_met], [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_a), cite(eu_dir_2014_24_art_58_2), cite(eu_dir_2014_24_art_58_5)]), answer(not_met, [requirement_found_not_met], [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_a), cite(eu_dir_2014_24_art_58_2), cite(eu_dir_2014_24_art_58_5)]), answer(not_met, [requirement_found_not_met], [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_a), cite(eu_dir_2014_24_art_58_2), cite(eu_dir_2014_24_art_58_5)]))]).
test(the_checklist_of_a_badly_typed_subject_is_its_input_problems) :-
    selection_criteria_article_58_profile_for(register_badly_typed, Requirements),
    selection_checklist(Requirements, input_problems([requirement_problems(1, [wrong_type(indicated_in_contract_notice_or_invitation)])])).
test(turnover_at_ceiling_is_permitted) :-
    single_instance(turnover_at_ceiling, Kind, Profile),
    requirement_permission(Profile, Kind, permitted, [all_conditions_met], Citations),
    clausal_msort(Citations, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_b), cite(eu_dir_2014_24_art_58_3), cite(eu_dir_2014_24_art_58_5)]).
test(turnover_one_cent_over_is_not_permitted) :-
    single_instance(turnover_one_cent_over_not_justified, Kind, Profile),
    requirement_permission(Profile, Kind, not_permitted, [turnover_excess_not_duly_justified], Citations),
    clausal_msort(Citations, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_b), cite(eu_dir_2014_24_art_58_3), cite(eu_dir_2014_24_art_58_5)]).
test(turnover_reasons_not_indicated_basis) :-
    single_instance(turnover_over_reasons_not_indicated, Kind, Profile),
    requirement_permission(Profile, Kind, not_permitted, [turnover_main_reasons_not_indicated], _).
test(ratio_methods_not_specified_basis) :-
    single_instance(ratio_methods_not_specified, Kind, Profile),
    requirement_permission(Profile, Kind, not_permitted, [ratio_methods_and_criteria_not_specified], _).
test(experience_conflict_fulfilment) :-
    single_instance(experience_conflict_established, Kind, Profile),
    requirement_fulfilment(Profile, Kind, may_be_found_not_met, [conflicting_interests_found], Citations),
    clausal_msort(Citations, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_c), cite(eu_dir_2014_24_art_58_4), cite(eu_dir_2014_24_art_58_5)]).
test(experience_no_conflict_fulfilment) :-
    single_instance(experience_no_conflict, Kind, Profile),
    requirement_fulfilment(Profile, Kind, met, [requirement_found_met], _).
test(services_not_needed_standing) :-
    single_instance(services_authorisation_not_needed, Kind, Profile),
    requirement_standing(Profile, Kind, not_permitted, [outside_services_authorisation_rule], _).
test(services_needed_standing) :-
    single_instance(services_authorisation_needed, Kind, Profile),
    requirement_standing(Profile, Kind, met, [requirement_found_met], _).
test(outside_criterion_standing) :-
    single_instance(outside_paragraphs_criterion, Kind, Profile),
    requirement_standing(Profile, Kind, not_permitted, [criterion_outside_paragraphs_2_to_4], [cite(eu_dir_2014_24_art_58_1)]).
test(standing_has_exactly_one_answer) :-
    single_instance(register_appropriate_unsure, Kind, Profile),
    findall(Result - Basis - Citations, requirement_standing(Profile, Kind, Result, Basis, Citations), Answers),
    length(Answers, 1).
test(the_input_check_on_a_badly_typed_profile) :-
    single_instance(register_badly_typed, _, Profile),
    selection_criteria_article_58_input_problems(Profile, [wrong_type(indicated_in_contract_notice_or_invitation)]).
test(the_input_check_on_a_well_typed_profile) :-
    single_instance(register_met, _, Profile),
    selection_criteria_article_58_input_problems(Profile, []).
test(not_indicated_basis_atom_is_exported) :-
    not_indicated_in_contract_notice_or_invitation.
test(not_indicated_basis) :-
    single_instance(register_not_indicated, Kind, Profile),
    requirement_permission(Profile, Kind, not_permitted, [not_indicated_in_contract_notice_or_invitation], _).
test(not_indicated_standing) :-
    single_instance(register_not_indicated, Kind, Profile),
    requirement_standing(Profile, Kind, not_permitted, [not_indicated_in_contract_notice_or_invitation], _).
test(not_appropriate_basis_atom_is_exported) :-
    not_appropriate_to_ensure_capacity.
test(not_appropriate_basis) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, false), attribute(related_and_proportionate_to_subject_matter, true)], professional_risk_indemnity_insurance, not_permitted, [not_appropriate_to_ensure_capacity], Citations),
    clausal_msort(Citations, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_b), cite(eu_dir_2014_24_art_58_3), cite(eu_dir_2014_24_art_58_5)]).
test(appropriate_true_is_permitted) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true)], professional_risk_indemnity_insurance, permitted, [all_conditions_met], _).
test(not_related_basis_atom_is_exported) :-
    not_related_and_proportionate_to_subject_matter.
test(not_related_basis) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, false)], other_technical_and_professional_ability, not_permitted, [not_related_and_proportionate_to_subject_matter], Citations),
    clausal_msort(Citations, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_c), cite(eu_dir_2014_24_art_58_4), cite(eu_dir_2014_24_art_58_5)]).
test(not_related_with_an_absent_notice_is_still_not_permitted) :-
    requirement_permission([attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, false)], other_technical_and_professional_ability, not_permitted, [not_related_and_proportionate_to_subject_matter], _).
test(ratio_not_transparent_basis_atom_is_exported) :-
    ratio_methods_and_criteria_not_transparent_objective_non_discriminatory.
test(ratio_not_transparent_basis) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(ratio_methods_and_criteria_specified, true), attribute(ratio_methods_and_criteria_transparent_objective_non_discriminatory, false)], financial_ratio, not_permitted, [ratio_methods_and_criteria_not_transparent_objective_non_discriminatory], Citations),
    clausal_msort(Citations, [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_b), cite(eu_dir_2014_24_art_58_3), cite(eu_dir_2014_24_art_58_5)]).
test(ratio_transparent_is_permitted) :-
    single_instance(ratio_methods_specified, Kind, Profile),
    requirement_permission(Profile, Kind, permitted, [all_conditions_met], _).
test(permission_verdict_decided_by_the_outside_criterion) :-
    selection_criteria_article_58_profile_for(ranked_conflict_over_not_permitted, Requirements),
    selection_permission_verdict(Requirements, not_permitted, requirement_at(1, outside_paragraphs_2_to_4), [cite(eu_dir_2014_24_art_58_1)]).
test(qualification_verdict_decided_by_the_conflict) :-
    selection_criteria_article_58_profile_for(ranked_conflict_over_not_permitted, Requirements),
    selection_qualification_verdict(Requirements, may_be_found_not_qualified, requirement_at(2, experience_references), _).
test(qualification_verdict_decided_by_the_requirement_not_met) :-
    selection_criteria_article_58_profile_for(ranked_not_met_first, Requirements),
    selection_qualification_verdict(Requirements, not_qualified, requirement_at(1, professional_register), [cite(eu_dir_2014_24_art_58_1), cite(eu_dir_2014_24_art_58_1_a), cite(eu_dir_2014_24_art_58_2), cite(eu_dir_2014_24_art_58_5)]).
test(qualification_verdict_asks_for_the_notice) :-
    selection_criteria_article_58_profile_for(register_notice_absent, Requirements),
    selection_qualification_verdict(Requirements, indeterminate([indicated_in_contract_notice_or_invitation]), requirement_at(1, professional_register), []).
test(qualified_has_no_deciding_requirement) :-
    selection_criteria_article_58_profile_for(register_met, Requirements),
    selection_qualification_verdict(Requirements, qualified, no_requirement, []).
test(permission_verdict_of_a_permitted_list) :-
    selection_criteria_article_58_profile_for(turnover_at_ceiling, Requirements),
    selection_permission_verdict(Requirements, permitted, no_requirement, []).
test(permission_verdict_of_the_near_miss_is_not_permitted) :-
    selection_criteria_article_58_profile_for(turnover_one_cent_over_not_justified, Requirements),
    selection_permission_verdict(Requirements, not_permitted, requirement_at(1, minimum_yearly_turnover), _).

test(register_met_is_not_not_qualified, fail) :-
    status_of(register_met, not_qualified).
test(register_not_met_is_not_qualified_as_qualified, fail) :-
    status_of(register_not_met, qualified).
test(register_notice_absent_is_not_qualified_yet, fail) :-
    status_of(register_notice_absent, qualified).
test(register_not_indicated_is_not_qualified_as_qualified, fail) :-
    status_of(register_not_indicated, qualified).
test(register_appropriate_unsure_is_not_qualified_yet, fail) :-
    status_of(register_appropriate_unsure, qualified).
test(register_badly_typed_is_not_qualified, fail) :-
    status_of(register_badly_typed, qualified).
test(turnover_at_ceiling_is_not_depending_on_a_requirement_not_permitted, fail) :-
    status_of(turnover_at_ceiling, depends_on_requirement_not_permitted).
test(turnover_one_cent_over_is_not_qualified, fail) :-
    status_of(turnover_one_cent_over_not_justified, qualified).
test(turnover_over_reasons_not_indicated_is_not_qualified, fail) :-
    status_of(turnover_over_reasons_not_indicated, qualified).
test(turnover_one_cent_over_zero_reference_is_not_qualified, fail) :-
    status_of(turnover_one_cent_over_zero_reference, qualified).
test(services_authorisation_not_needed_is_not_qualified, fail) :-
    status_of(services_authorisation_not_needed, qualified).
test(ratio_methods_not_specified_is_not_qualified, fail) :-
    status_of(ratio_methods_not_specified, qualified).
test(experience_conflict_is_never_not_qualified, fail) :-
    status_of(experience_conflict_established, not_qualified).
test(outside_paragraphs_criterion_is_not_qualified, fail) :-
    status_of(outside_paragraphs_criterion, qualified).
test(ranked_not_met_first_is_not_may_be_found_not_qualified, fail) :-
    status_of(ranked_not_met_first, may_be_found_not_qualified).
test(ranked_conflict_over_not_permitted_does_not_depend_on_a_requirement_not_permitted, fail) :-
    status_of(ranked_conflict_over_not_permitted, depends_on_requirement_not_permitted).
test(turnover_one_cent_over_is_not_permitted_as_permitted, fail) :-
    single_instance(turnover_one_cent_over_not_justified, Kind, Profile),
    requirement_permission(Profile, Kind, permitted, _, _).
test(not_indicated_basis_is_not_given_when_indicated, fail) :-
    single_instance(register_met, Kind, Profile),
    requirement_permission(Profile, Kind, not_permitted, [not_indicated_in_contract_notice_or_invitation], _).
test(appropriate_true_is_not_the_not_appropriate_basis, fail) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true)], professional_risk_indemnity_insurance, _, [not_appropriate_to_ensure_capacity], _).
test(related_true_is_not_the_not_related_basis, fail) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true)], other_technical_and_professional_ability, _, [not_related_and_proportionate_to_subject_matter], _).
test(ratio_transparent_is_not_the_not_transparent_basis, fail) :-
    single_instance(ratio_methods_specified, Kind, Profile),
    requirement_permission(Profile, Kind, _, [ratio_methods_and_criteria_not_transparent_objective_non_discriminatory], _).
test(permission_verdict_of_the_near_miss_is_not_permitted_as_permitted, fail) :-
    selection_criteria_article_58_profile_for(turnover_one_cent_over_not_justified, Requirements),
    selection_permission_verdict(Requirements, permitted, _, _).

cp_test_names([every_subject_has_exactly_one_verdict, every_subject_is_resolvable, the_status_values_are_the_four_qualification_verdicts, register_met_is_qualified, register_not_met_is_not_qualified, register_notice_absent_asks_for_the_notice, register_not_indicated_depends_on_a_requirement_not_permitted, register_appropriate_unsure_is_referred, register_badly_typed_has_input_problems, turnover_at_ceiling_is_qualified, turnover_one_cent_over_depends_on_a_requirement_not_permitted, turnover_over_justified_with_reasons_is_qualified, turnover_over_reasons_not_indicated_depends_on_a_requirement_not_permitted, turnover_zero_is_qualified, turnover_one_cent_over_zero_reference_depends_on_a_requirement_not_permitted, services_authorisation_needed_is_qualified, services_authorisation_not_needed_depends_on_a_requirement_not_permitted, ratio_methods_specified_is_qualified, ratio_methods_not_specified_depends_on_a_requirement_not_permitted, experience_conflict_may_be_found_not_qualified, experience_no_conflict_is_qualified, outside_paragraphs_criterion_depends_on_a_requirement_not_permitted, no_requirements_is_qualified, ranked_not_met_first_is_not_qualified, ranked_conflict_over_not_permitted_may_be_found_not_qualified, the_status_projection_matches_the_decision, every_declared_subject_has_a_nonempty_checklist, no_requirements_has_an_empty_checklist, the_checklist_row_of_a_requirement_not_met, the_checklist_of_a_badly_typed_subject_is_its_input_problems, turnover_at_ceiling_is_permitted, turnover_one_cent_over_is_not_permitted, turnover_reasons_not_indicated_basis, ratio_methods_not_specified_basis, experience_conflict_fulfilment, experience_no_conflict_fulfilment, services_not_needed_standing, services_needed_standing, outside_criterion_standing, standing_has_exactly_one_answer, the_input_check_on_a_badly_typed_profile, the_input_check_on_a_well_typed_profile, not_indicated_basis_atom_is_exported, not_indicated_basis, not_indicated_standing, not_appropriate_basis_atom_is_exported, not_appropriate_basis, appropriate_true_is_permitted, not_related_basis_atom_is_exported, not_related_basis, not_related_with_an_absent_notice_is_still_not_permitted, ratio_not_transparent_basis_atom_is_exported, ratio_not_transparent_basis, ratio_transparent_is_permitted, permission_verdict_decided_by_the_outside_criterion, qualification_verdict_decided_by_the_conflict, qualification_verdict_decided_by_the_requirement_not_met, qualification_verdict_asks_for_the_notice, qualified_has_no_deciding_requirement, permission_verdict_of_a_permitted_list, permission_verdict_of_the_near_miss_is_not_permitted]).
cp_test_fail_names([register_met_is_not_not_qualified, register_not_met_is_not_qualified_as_qualified, register_notice_absent_is_not_qualified_yet, register_not_indicated_is_not_qualified_as_qualified, register_appropriate_unsure_is_not_qualified_yet, register_badly_typed_is_not_qualified, turnover_at_ceiling_is_not_depending_on_a_requirement_not_permitted, turnover_one_cent_over_is_not_qualified, turnover_over_reasons_not_indicated_is_not_qualified, turnover_one_cent_over_zero_reference_is_not_qualified, services_authorisation_not_needed_is_not_qualified, ratio_methods_not_specified_is_not_qualified, experience_conflict_is_never_not_qualified, outside_paragraphs_criterion_is_not_qualified, ranked_not_met_first_is_not_may_be_found_not_qualified, ranked_conflict_over_not_permitted_does_not_depend_on_a_requirement_not_permitted, turnover_one_cent_over_is_not_permitted_as_permitted, not_indicated_basis_is_not_given_when_indicated, appropriate_true_is_not_the_not_appropriate_basis, related_true_is_not_the_not_related_basis, ratio_transparent_is_not_the_not_transparent_basis, permission_verdict_of_the_near_miss_is_not_permitted_as_permitted]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
