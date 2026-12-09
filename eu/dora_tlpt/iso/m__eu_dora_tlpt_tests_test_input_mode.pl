% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_kernel, [dora_tlpt_input_problems/2]).
:- use_module(m__eu_dora_tlpt_dora_tlpt, [dora_tlpt_status/2, dora_tlpt_status_values/1, tlpt_identification_basis/3, tlpt_duty/3, tlpt_tester_requirements_required/3, tlpt_tester_requirements_complete/3, tlpt_tester_requirements_outstanding/3]).
:- use_module(m__eu_dora_tlpt_fixtures, [dora_tlpt_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    dora_tlpt_status(Profile, tlpt_required(at_least_every_three_years)).
test(identification_holds_with_result_and_citations_bound) :-
    dora_tlpt_profile_for(credit_institution_systemic, Profile),
    tlpt_identification_basis(Profile, listed_for_tlpt(point_a), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_a)]).
test(duty_holds_with_not_identified_bound) :-
    dora_tlpt_profile_for(unidentified_entity, Profile),
    tlpt_duty(Profile, no_tlpt_duty(not_identified), [cite(eu_reg_2022_2554_art_26_1), cite(eu_reg_2022_2554_art_26_8)]).
test(required_holds_with_the_internal_list_bound) :-
    dora_tlpt_profile_for(internal_testers_all_met, Profile),
    tlpt_tester_requirements_required(Profile, required([use_testers_of_highest_suitability_and_reputability, use_testers_with_capabilities_and_specific_expertise, use_testers_certified_or_adhering_to_codes_of_conduct, use_testers_providing_independent_assurance_or_audit_report, use_testers_covered_by_professional_indemnity_insurances, obtain_approval_for_use_of_internal_testers, have_resources_and_conflicts_of_interest_verified_by_competent_authority, use_external_threat_intelligence_provider]), _).
test(complete_holds_with_the_verdict_bound) :-
    dora_tlpt_profile_for(external_testers_all_met, Profile),
    tlpt_tester_requirements_complete(Profile, complete, _).
test(outstanding_holds_with_the_list_bound) :-
    dora_tlpt_profile_for(internal_testers_approval_refused, Profile),
    tlpt_tester_requirements_outstanding(Profile, outstanding([obtain_approval_for_use_of_internal_testers]), _).
test(input_problems_hold_with_the_problems_bound) :-
    dora_tlpt_profile_for(float_premium, Profile),
    tlpt_duty(Profile, input_problems([wrong_type(gross_written_premium_eur)]), []).
test(an_unbound_profile_is_wrong_type_profile) :-
    dora_tlpt_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(an_item_that_is_not_an_attribute_is_wrong_type_profile) :-
    dora_tlpt_input_problems([key - value], Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_an_unbound_item_is_wrong_type_profile) :-
    dora_tlpt_input_problems([attribute(dora_entity_type, trading_venue), _], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_named_as_given) :-
    dora_tlpt_input_problems([attribute(Key, 1)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_tlpt_input_problems([attribute(_FirstKey, 1), attribute(_SecondKey, 2)], Problems),
    length(Problems, 2).
test(the_same_unbound_key_twice_is_one_key) :-
    dora_tlpt_input_problems([attribute(SameKey, 1), attribute(SameKey, 2)], Problems),
    length(Problems, 1).
test(an_unknown_key_with_an_unbound_value_is_only_unknown) :-
    dora_tlpt_input_problems([attribute(foreign_key, _)], Problems),
    Problems == [unknown_key(foreign_key)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_tlpt_input_problems([attribute(dora_entity_type, _)], Problems),
    Problems == [wrong_type(dora_entity_type)].
test(a_number_key_is_unknown) :-
    dora_tlpt_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].
test(unsure_is_a_value_of_a_judgement_key) :-
    dora_tlpt_input_problems([attribute(contracts_with_external_testers_require_sound_management_of_tlpt_results, unsure)], Problems),
    Problems == [].
test(unsure_is_no_value_of_the_tester_kind) :-
    dora_tlpt_input_problems([attribute(tlpt_tester_kind, unsure)], Problems),
    Problems == [wrong_type(tlpt_tester_kind)].
test(a_present_tester_key_is_checked_in_the_duty_query) :-
    tlpt_duty([attribute(use_of_internal_testers_approved_by_authority, unsure)], Result, Citations),
    Result == input_problems([wrong_type(use_of_internal_testers_approved_by_authority)]),
    Citations == [].

test(every_other_bound_status_is_rejected, fail) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    dora_tlpt_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, tlpt_required(at_least_every_three_years)),
    dora_tlpt_status(Profile, Other).
test(a_wrong_bound_point_is_rejected, fail) :-
    dora_tlpt_profile_for(credit_institution_systemic, Profile),
    tlpt_identification_basis(Profile, listed_for_tlpt(point_b), _).
test(incomplete_is_rejected_when_complete, fail) :-
    dora_tlpt_profile_for(external_testers_all_met, Profile),
    tlpt_tester_requirements_complete(Profile, incomplete, _).

cp_test_names([status_holds_with_the_verdict_bound, identification_holds_with_result_and_citations_bound, duty_holds_with_not_identified_bound, required_holds_with_the_internal_list_bound, complete_holds_with_the_verdict_bound, outstanding_holds_with_the_list_bound, input_problems_hold_with_the_problems_bound, an_unbound_profile_is_wrong_type_profile, an_item_that_is_not_an_attribute_is_wrong_type_profile, a_list_with_an_unbound_item_is_wrong_type_profile, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_unknown_key_with_an_unbound_value_is_only_unknown, an_unbound_value_of_a_contract_key_is_wrong_type, a_number_key_is_unknown, unsure_is_a_value_of_a_judgement_key, unsure_is_no_value_of_the_tester_kind, a_present_tester_key_is_checked_in_the_duty_query]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_wrong_bound_point_is_rejected, incomplete_is_rejected_when_complete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
