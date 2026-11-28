% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_selection_criteria_article_58_queries, [selection_criteria_article_58_profile_keys/1, selection_criteria_article_58_what_if/4, professional_register/0, outside_paragraphs_2_to_4/0, operator_meets_requirement/0, unsure/0]).
:- use_module(m__eu_procurement_selection_criteria_article_58_kernel, [selection_criteria_article_58_input_problems/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [selection_criteria_article_58_status/2, requirement_standing/5, requirement_permission/5]).
:- use_module(m__eu_procurement_selection_criteria_article_58_fixtures, [selection_criteria_article_58_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    selection_criteria_article_58_profile_keys(ProfileKeys),
    ProfileKeys == [services_procurement_procedure, authorisation_or_membership_needed_in_country_of_origin, indicated_in_contract_notice_or_invitation, appropriate_to_ensure_capacity, related_and_proportionate_to_subject_matter, required_minimum_yearly_turnover_euro_cents, turnover_reference_value_euro_cents, turnover_excess_duly_justified, turnover_main_reasons_indicated, ratio_methods_and_criteria_specified, ratio_methods_and_criteria_transparent_objective_non_discriminatory, operator_meets_requirement, conflicting_interests_established].
test(the_root_vocabulary_is_reachable) :-
    professional_register,
    outside_paragraphs_2_to_4,
    operator_meets_requirement,
    unsure.
test(the_re_exported_input_check_names_an_unknown_key) :-
    selection_criteria_article_58_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(status_query_reads_the_qualification) :-
    selection_criteria_article_58_profile_for(turnover_at_ceiling, Requirements),
    findall(Status, selection_criteria_article_58_status(Requirements, Status), Statuses),
    Statuses == [qualified].
test(standing_query_reads_the_standing) :-
    selection_criteria_article_58_profile_for(experience_conflict_established, [requirement(RequirementKind, Profile)]),
    requirement_standing(Profile, RequirementKind, may_be_found_not_met, [conflicting_interests_found], _).
test(permission_query_surfaces_the_unmet_obligation) :-
    selection_criteria_article_58_profile_for(turnover_over_reasons_not_indicated, [requirement(RequirementKind, Profile)]),
    requirement_permission(Profile, RequirementKind, not_permitted, [turnover_main_reasons_not_indicated], _).
test(what_if_meeting_the_requirement_qualifies) :-
    selection_criteria_article_58_profile_for(register_not_met, Requirements),
    selection_criteria_article_58_what_if(Requirements, 1, attribute(operator_meets_requirement, true), qualified).
test(what_if_a_justification_alone_leaves_the_missing_reasons) :-
    selection_criteria_article_58_profile_for(turnover_one_cent_over_not_justified, Requirements),
    selection_criteria_article_58_what_if(Requirements, 1, attribute(turnover_excess_duly_justified, true), depends_on_requirement_not_permitted).
test(what_if_the_turnover_is_lowered_to_the_ceiling) :-
    selection_criteria_article_58_profile_for(turnover_one_cent_over_not_justified, Requirements),
    selection_criteria_article_58_what_if(Requirements, 1, attribute(required_minimum_yearly_turnover_euro_cents, 20000000), qualified).
test(what_if_touches_only_its_position) :-
    selection_criteria_article_58_profile_for(ranked_not_met_first, Requirements),
    selection_criteria_article_58_what_if(Requirements, 2, attribute(conflicting_interests_established, false), not_qualified).
test(what_if_at_the_first_position_reaches_the_conflict) :-
    selection_criteria_article_58_profile_for(ranked_not_met_first, Requirements),
    selection_criteria_article_58_what_if(Requirements, 1, attribute(operator_meets_requirement, true), may_be_found_not_qualified).
test(what_if_with_a_badly_typed_value_gives_input_problems) :-
    selection_criteria_article_58_profile_for(register_met, Requirements),
    selection_criteria_article_58_what_if(Requirements, 1, attribute(operator_meets_requirement, maybe), input_problems([requirement_problems(1, [wrong_type(operator_meets_requirement)])])).

test(what_if_meeting_the_requirement_does_not_disqualify, fail) :-
    selection_criteria_article_58_profile_for(register_not_met, Requirements),
    selection_criteria_article_58_what_if(Requirements, 1, attribute(operator_meets_requirement, true), not_qualified).

cp_test_names([profile_keys_are_the_contract_keys, the_root_vocabulary_is_reachable, the_re_exported_input_check_names_an_unknown_key, status_query_reads_the_qualification, standing_query_reads_the_standing, permission_query_surfaces_the_unmet_obligation, what_if_meeting_the_requirement_qualifies, what_if_a_justification_alone_leaves_the_missing_reasons, what_if_the_turnover_is_lowered_to_the_ceiling, what_if_touches_only_its_position, what_if_at_the_first_position_reaches_the_conflict, what_if_with_a_badly_typed_value_gives_input_problems]).
cp_test_fail_names([what_if_meeting_the_requirement_does_not_disqualify]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
