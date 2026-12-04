% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_queries, [gdpr_churches_and_religious_associations_profile_keys/1, gdpr_churches_and_religious_associations_what_if/4, gdpr_churches_and_religious_associations_eligibility/2, gdpr_churches_and_religious_associations_justification/3]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_kernel, [gdpr_churches_and_religious_associations_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_fixtures, [gdpr_churches_and_religious_associations_profile_for/2]).

profile_of(Subject, Profile) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile).

test(profile_keys_are_the_contract_keys) :-
    gdpr_churches_and_religious_associations_profile_keys(ProfileKeys),
    ProfileKeys == [body_is_church_or_religious_association_or_community, rules_applied_in_a_member_state, comprehensive_rules_relating_to_protection_with_regard_to_processing, rules_applied_at_entry_into_force_of_the_regulation, rules_brought_into_line_with_the_regulation, supervisory_authority_is_specific, specific_authority_fulfils_chapter_vi_conditions].
test(a_well_formed_fixture_has_no_problem) :-
    profile_of(specific_authority_meeting_chapter_vi, Profile),
    gdpr_churches_and_religious_associations_input_problems(Profile, []).
test(an_atom_is_not_a_profile) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems(not_a_profile, Problems), ProblemLists),
    ProblemLists == [[wrong_type(profile)]].
test(eligibility_eligible_when_all_conditions_hold) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    findall(Eligibility, gdpr_churches_and_religious_associations_eligibility(Profile, Eligibility), Classes),
    Classes == [eligible].
test(eligibility_ineligible_when_a_condition_fails) :-
    profile_of(not_a_religious_body, Profile),
    findall(Eligibility, gdpr_churches_and_religious_associations_eligibility(Profile, Eligibility), Classes),
    Classes == [ineligible].
test(eligibility_indeterminate_for_every_status_compound) :-
    findall(Subject - Eligibility, (member(Subject, [body_status_not_stated, entry_statement_not_given, comprehensive_rules_unsure, malformed_judgement_value]), profile_of(Subject, Profile), gdpr_churches_and_religious_associations_eligibility(Profile, Eligibility)), Pairs),
    Pairs == [body_status_not_stated - indeterminate, entry_statement_not_given - indeterminate, comprehensive_rules_unsure - indeterminate, malformed_judgement_value - indeterminate].
test(justification_every_item_is_cited) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    gdpr_churches_and_religious_associations_justification(Profile, eligible, Items),
    findall(Identifier, member(item(Identifier, met, cite(eu_reg_2016_679_art_91_1)), Items), Identifiers),
    Identifiers == [body_is_church_or_religious_association_or_community, rules_applied_in_a_member_state, comprehensive_rules_relating_to_protection_with_regard_to_processing, rules_applied_at_entry_into_force_of_the_regulation, rules_brought_into_line_with_the_regulation].
test(justification_names_the_failed_condition) :-
    profile_of(not_a_religious_body, Profile),
    gdpr_churches_and_religious_associations_justification(Profile, ineligible, Items),
    member(item(body_is_church_or_religious_association_or_community, unmet(condition_not_met), cite(eu_reg_2016_679_art_91_1)), Items).
test(justification_marks_an_unsure_judgement_unknown) :-
    profile_of(comprehensive_rules_unsure, Profile),
    gdpr_churches_and_religious_associations_justification(Profile, indeterminate, Items),
    member(item(comprehensive_rules_relating_to_protection_with_regard_to_processing, unknown([comprehensive_rules_relating_to_protection_with_regard_to_processing]), cite(eu_reg_2016_679_art_91_1)), Items).
test(what_if_the_body_is_not_religious_flips_to_not_covered) :-
    profile_of(rules_continue_all_conditions_met, Profile),
    findall(Status, gdpr_churches_and_religious_associations_what_if(Profile, body_is_church_or_religious_association_or_community, false, Status), Statuses),
    Statuses == [church_rules_not_covered_by_article_91_1].
test(what_if_the_body_status_is_stated_resolves_the_indeterminate) :-
    profile_of(body_status_not_stated, Profile),
    gdpr_churches_and_religious_associations_what_if(Profile, body_is_church_or_religious_association_or_community, true, church_rules_may_continue_to_apply).
test(what_if_the_judgement_is_settled_resolves_the_referral) :-
    profile_of(comprehensive_rules_unsure, Profile),
    gdpr_churches_and_religious_associations_what_if(Profile, comprehensive_rules_relating_to_protection_with_regard_to_processing, true, church_rules_may_continue_to_apply).

test(eligibility_failed_condition_is_not_eligible, fail) :-
    profile_of(not_a_religious_body, Profile),
    gdpr_churches_and_religious_associations_eligibility(Profile, eligible).
test(what_if_on_a_non_list_has_no_answer, fail) :-
    gdpr_churches_and_religious_associations_what_if(not_a_profile, rules_applied_in_a_member_state, true, _).

cp_test_names([profile_keys_are_the_contract_keys, a_well_formed_fixture_has_no_problem, an_atom_is_not_a_profile, eligibility_eligible_when_all_conditions_hold, eligibility_ineligible_when_a_condition_fails, eligibility_indeterminate_for_every_status_compound, justification_every_item_is_cited, justification_names_the_failed_condition, justification_marks_an_unsure_judgement_unknown, what_if_the_body_is_not_religious_flips_to_not_covered, what_if_the_body_status_is_stated_resolves_the_indeterminate, what_if_the_judgement_is_settled_resolves_the_referral]).
cp_test_fail_names([eligibility_failed_condition_is_not_eligible, what_if_on_a_non_list_has_no_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
