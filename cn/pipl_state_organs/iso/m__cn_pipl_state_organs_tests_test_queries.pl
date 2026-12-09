% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_queries, [pipl_state_organs_profile_keys/1, pipl_state_organs_what_if/4, pipl_state_organs_coverage_checklist/2, pipl_state_organs_eligibility/2]).
:- use_module(m__cn_pipl_state_organs_kernel, [pipl_state_organs_input_problems/2]).
:- use_module(m__cn_pipl_state_organs_fixtures, [pipl_state_organs_profile_for/2]).

item_cited(item(_, _, cite(Key))) :-
    atom(Key).

test(profile_keys_are_the_contract_keys) :-
    pipl_state_organs_profile_keys(ProfileKeys),
    ProfileKeys == [pinned_text_in_force_on_reference_day, handler_category, processing_for_statutory_duties, within_statutory_authority_and_procedure, within_necessary_scope_and_limit, article_18_1_case, notice_would_hinder_statutory_duties, provision_abroad_intended, provision_abroad_truly_necessary, security_assessment_conducted].
test(input_problems_reexported) :-
    pipl_state_organs_input_problems([attribute(colour, blue)], [unknown_key(colour)]).
test(eligibility_state_organ_reached) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    findall(Decision, pipl_state_organs_eligibility(Profile, Decision), Decisions),
    Decisions == [section_reaches_body].
test(eligibility_authorised_reached) :-
    pipl_state_organs_profile_for(authorised_organisation_for_statutory_duties, Profile),
    pipl_state_organs_eligibility(Profile, section_reaches_body).
test(eligibility_other_handler_not_reached) :-
    pipl_state_organs_profile_for(other_handler_processing, Profile),
    findall(Decision, pipl_state_organs_eligibility(Profile, Decision), Decisions),
    Decisions == [section_does_not_reach_body].
test(eligibility_text_not_in_force_not_reached) :-
    pipl_state_organs_profile_for(state_organ_text_not_in_force, Profile),
    pipl_state_organs_eligibility(Profile, section_does_not_reach_body).
test(eligibility_authorised_not_for_duties_not_reached) :-
    pipl_state_organs_profile_for(authorised_organisation_not_for_statutory_duties, Profile),
    pipl_state_organs_eligibility(Profile, section_does_not_reach_body).
test(eligibility_empty_profile_undetermined) :-
    findall(Decision, pipl_state_organs_eligibility([], Decision), Decisions),
    Decisions == [reach_undetermined].
test(eligibility_purpose_unstated_undetermined) :-
    pipl_state_organs_profile_for(authorised_organisation_purpose_unstated, Profile),
    pipl_state_organs_eligibility(Profile, reach_undetermined).
test(eligibility_malformed_undetermined) :-
    pipl_state_organs_profile_for(profile_with_unknown_key, Profile),
    pipl_state_organs_eligibility(Profile, reach_undetermined).
test(checklist_every_item_cited) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    findall(Checklist, pipl_state_organs_coverage_checklist(Profile, Checklist), [Checklist]),
    length(Checklist, 4),
    maplist(item_cited, Checklist).
test(checklist_purpose_item_cites_article_37) :-
    pipl_state_organs_profile_for(authorised_organisation_for_statutory_duties, Profile),
    pipl_state_organs_coverage_checklist(Profile, Checklist),
    member(item(processing_purpose_within_section, met, cite(cn_pipl_art_37_p1)), Checklist).
test(checklist_other_handler_unmet) :-
    pipl_state_organs_profile_for(other_handler_processing, Profile),
    pipl_state_organs_coverage_checklist(Profile, Checklist),
    member(item(body_category_within_section, unmet(section_not_applicable), cite(cn_pipl_art_33_p1)), Checklist).
test(checklist_missing_key_unknown) :-
    pipl_state_organs_profile_for(handler_category_unstated, Profile),
    pipl_state_organs_coverage_checklist(Profile, Checklist),
    member(item(body_category_within_section, unknown([handler_category]), cite(cn_pipl_art_33_p1)), Checklist).
test(checklist_malformed_profile_single_item) :-
    pipl_state_organs_profile_for(crisp_key_given_unsure, Profile),
    pipl_state_organs_coverage_checklist(Profile, Checklist),
    Checklist == [item(profile_well_formed, unknown([wrong_type(pinned_text_in_force_on_reference_day)]), cite(cn_pipl_art_33_p1))].
test(what_if_other_handler_flips_coverage) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    findall(Status, pipl_state_organs_what_if(Profile, handler_category, other_handler, Status), Statuses),
    Statuses == [section_not_applicable].
test(what_if_authorised_organisation) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    pipl_state_organs_what_if(Profile, handler_category, authorised_public_affairs_organisation, applies_to_authorised_organisation).
test(what_if_adds_an_absent_key) :-
    pipl_state_organs_what_if([], pinned_text_in_force_on_reference_day, true, indeterminate([handler_category])).
test(what_if_bad_value_is_an_input_problem) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    pipl_state_organs_what_if(Profile, handler_category, ministry, input_problems([wrong_type(handler_category)])).
test(what_if_unchanged_key_keeps_status) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    pipl_state_organs_what_if(Profile, handler_category, state_organ, applies_to_state_organ).

test(eligibility_other_handler_is_not_reached, fail) :-
    pipl_state_organs_profile_for(other_handler_processing, Profile),
    pipl_state_organs_eligibility(Profile, section_reaches_body).
test(what_if_other_handler_is_not_reached, fail) :-
    pipl_state_organs_profile_for(state_organ_full_compliance, Profile),
    pipl_state_organs_what_if(Profile, handler_category, other_handler, applies_to_state_organ).

cp_test_names([profile_keys_are_the_contract_keys, input_problems_reexported, eligibility_state_organ_reached, eligibility_authorised_reached, eligibility_other_handler_not_reached, eligibility_text_not_in_force_not_reached, eligibility_authorised_not_for_duties_not_reached, eligibility_empty_profile_undetermined, eligibility_purpose_unstated_undetermined, eligibility_malformed_undetermined, checklist_every_item_cited, checklist_purpose_item_cites_article_37, checklist_other_handler_unmet, checklist_missing_key_unknown, checklist_malformed_profile_single_item, what_if_other_handler_flips_coverage, what_if_authorised_organisation, what_if_adds_an_absent_key, what_if_bad_value_is_an_input_problem, what_if_unchanged_key_keeps_status]).
cp_test_fail_names([eligibility_other_handler_is_not_reached, what_if_other_handler_is_not_reached]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
