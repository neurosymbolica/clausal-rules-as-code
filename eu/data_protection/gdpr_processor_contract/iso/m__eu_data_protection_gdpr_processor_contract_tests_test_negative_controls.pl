% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_processor_contract_processor_contract_status, [processor_contract_status/2, contract_missing_stipulations/2, processor_contract_status_status/2, processor_contract_status_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_fixtures, [gdpr_processor_contract_profile_for/2]).

subject_status(Subject, Status) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    processor_contract_status(Profile, Status).

subject_missing(Subject, Missing) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    contract_missing_stipulations(Profile, Missing).

test(the_status_table_has_a_near_miss_atom) :-
    processor_contract_status_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    findall(Status, processor_contract_status_status(Profile, Status), [_]).
test(complete_contract_is_eligible) :-
    subject_status(eligible_no_subprocessor, eligible).
test(one_missing_point_is_ineligible) :-
    subject_missing(ineligible_missing_audit_rights, [stipulates_information_and_audit_rights]).
test(third_country_law_is_ineligible) :-
    subject_missing(ineligible_governed_by_third_country_law, [contract_governed_by_union_or_member_state_law]).
test(not_on_behalf_is_not_applicable) :-
    subject_status(not_applicable_not_on_behalf, not_applicable).
test(absent_role_gate_is_indeterminate) :-
    subject_status(indeterminate_absent_role_gate, indeterminate([processing_on_behalf_of_controller])).
test(unsure_role_gate_refers) :-
    subject_status(referred_role_unsure, needs_legal_review(open_textured(processing_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8)), _)).
test(processor_as_controller_is_deferred) :-
    subject_status(referred_processor_became_controller, needs_legal_review(deferred_provision(cite(eu_reg_2016_679_art_28_10)), _)).
test(absent_duration_is_indeterminate) :-
    subject_status(indeterminate_missing_duration, indeterminate([contract_sets_out_duration])).
test(unsure_binding_refers) :-
    subject_status(referred_unsure_binding, needs_legal_review(open_textured(contract_binding_on_processor, cite(eu_reg_2016_679_art_28_3)), _)).
test(conduct_false_law_requires_is_eligible) :-
    subject_status(eligible_article_29_law_requires, eligible).
test(conduct_false_law_does_not_require_is_ineligible) :-
    subject_missing(ineligible_article_29_law_does_not_require, [processing_only_on_controller_instructions]).
test(conduct_false_law_absent_refers) :-
    subject_status(referred_article_29_law_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_29), cite(eu_reg_2016_679_art_29)), _)).
test(conduct_true_is_eligible) :-
    subject_status(eligible_article_29_true, eligible).
test(prior_specific_authorisation_is_eligible) :-
    subject_status(eligible_specific_written, eligible).
test(authorisation_after_engagement_is_ineligible) :-
    subject_missing(ineligible_authorisation_after_engagement, [subprocessor_authorisation_given_before_engagement]).
test(general_authorisation_with_objection_is_eligible) :-
    subject_status(eligible_general_written, eligible).
test(no_opportunity_to_object_is_ineligible) :-
    subject_missing(ineligible_no_opportunity_to_object, [controller_given_opportunity_to_object]).
test(no_authorisation_is_ineligible_and_unread_keys_stay_silent) :-
    subject_missing(ineligible_no_authorisation, [subprocessor_authorisation]).
test(adopted_standard_clauses_stay_eligible) :-
    subject_status(eligible_with_standard_clauses, eligible).
test(duplicate_and_unknown_are_input_problems) :-
    subject_status(input_problems_duplicate_and_unknown, input_problems([duplicate_key(contract_in_writing), unknown_key(colour)])).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    findall(Status, processor_contract_status_status(Profile, Status), [BaselineStatus]),
    processor_contract_status_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    processor_contract_status_status(Profile, Other).
test(one_missing_point_is_not_eligible, fail) :-
    subject_status(ineligible_missing_audit_rights, eligible).
test(complete_contract_is_not_ineligible, fail) :-
    subject_status(eligible_no_subprocessor, ineligible).
test(union_law_contract_misses_nothing, fail) :-
    subject_missing(eligible_no_subprocessor, [contract_governed_by_union_or_member_state_law]).
test(on_behalf_is_not_not_applicable, fail) :-
    subject_status(eligible_no_subprocessor, not_applicable).
test(stated_role_gate_is_not_indeterminate, fail) :-
    subject_status(eligible_no_subprocessor, indeterminate(_)).
test(true_role_gate_does_not_refer, fail) :-
    subject_status(eligible_no_subprocessor, needs_legal_review(open_textured(processing_on_behalf_of_controller, _), _)).
test(processor_not_determining_is_not_deferred, fail) :-
    subject_status(eligible_no_subprocessor, needs_legal_review(deferred_provision(_), _)).
test(absent_duration_is_not_eligible, fail) :-
    subject_status(indeterminate_missing_duration, eligible).
test(true_binding_does_not_refer, fail) :-
    subject_status(eligible_no_subprocessor, needs_legal_review(_, _)).
test(conduct_false_law_does_not_require_is_not_eligible, fail) :-
    subject_status(ineligible_article_29_law_does_not_require, eligible).
test(conduct_false_law_attested_does_not_refer, fail) :-
    subject_status(eligible_article_29_law_requires, needs_legal_review(cross_reference_unresolved(_, _), _)).
test(conduct_true_is_not_ineligible, fail) :-
    subject_status(eligible_article_29_true, ineligible).
test(authorisation_after_engagement_is_not_eligible, fail) :-
    subject_status(ineligible_authorisation_after_engagement, eligible).
test(prior_specific_authorisation_is_not_ineligible, fail) :-
    subject_status(eligible_specific_written, ineligible).
test(general_authorisation_with_objection_is_not_ineligible, fail) :-
    subject_status(eligible_general_written, ineligible).
test(no_authorisation_is_not_eligible, fail) :-
    subject_status(ineligible_no_authorisation, eligible).
test(adopted_standard_clauses_do_not_make_ineligible, fail) :-
    subject_status(eligible_with_standard_clauses, ineligible).
test(well_formed_profile_has_no_input_problems, fail) :-
    subject_status(eligible_no_subprocessor, input_problems(_)).
test(input_problems_profile_gets_no_status, fail) :-
    subject_status(input_problems_duplicate_and_unknown, eligible).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, complete_contract_is_eligible, one_missing_point_is_ineligible, third_country_law_is_ineligible, not_on_behalf_is_not_applicable, absent_role_gate_is_indeterminate, unsure_role_gate_refers, processor_as_controller_is_deferred, absent_duration_is_indeterminate, unsure_binding_refers, conduct_false_law_requires_is_eligible, conduct_false_law_does_not_require_is_ineligible, conduct_false_law_absent_refers, conduct_true_is_eligible, prior_specific_authorisation_is_eligible, authorisation_after_engagement_is_ineligible, general_authorisation_with_objection_is_eligible, no_opportunity_to_object_is_ineligible, no_authorisation_is_ineligible_and_unread_keys_stay_silent, adopted_standard_clauses_stay_eligible, duplicate_and_unknown_are_input_problems]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, one_missing_point_is_not_eligible, complete_contract_is_not_ineligible, union_law_contract_misses_nothing, on_behalf_is_not_not_applicable, stated_role_gate_is_not_indeterminate, true_role_gate_does_not_refer, processor_not_determining_is_not_deferred, absent_duration_is_not_eligible, true_binding_does_not_refer, conduct_false_law_does_not_require_is_not_eligible, conduct_false_law_attested_does_not_refer, conduct_true_is_not_ineligible, authorisation_after_engagement_is_not_eligible, prior_specific_authorisation_is_not_ineligible, general_authorisation_with_objection_is_not_ineligible, no_authorisation_is_not_eligible, adopted_standard_clauses_do_not_make_ineligible, well_formed_profile_has_no_input_problems, input_problems_profile_gets_no_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
